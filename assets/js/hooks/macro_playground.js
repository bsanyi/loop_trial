import {Compartment, EditorState} from "@codemirror/state"
import {EditorView} from "@codemirror/view"
import {basicSetup} from "codemirror"
import {elixir} from "codemirror-lang-elixir"
import {oneDark} from "@codemirror/theme-one-dark"
import {vim} from "@replit/codemirror-vim"

const SOURCE_UPDATE_DEBOUNCE_MS = 90

const MacroPlayground = {
  mounted() {
    this.sourceEditorHost = this.el.querySelector("[data-role='source-editor']")
    this.expandedEditorHost = this.el.querySelector("[data-role='expanded-editor']")
    this.sourceInitial = this.el.querySelector("[data-role='source-initial']")
    this.expandedInitial = this.el.querySelector("[data-role='expanded-initial']")
    this.strategySelect = this.el.querySelector("[data-role='strategy-select']")
    this.vimToggle = this.el.querySelector("[data-role='vim-toggle']")
    this.copySourceButton = this.el.querySelector("[data-role='copy-source']")
    this.copyExpandedButton = this.el.querySelector("[data-role='copy-expanded']")
    this.demoButtons = Array.from(this.el.querySelectorAll("[data-role='example-button']"))
    this.sourcePanel = this.el.querySelector("#source-panel")
    this.vimCompartment = new Compartment()
    this.pushTimer = null
    this.skipNextSourcePush = false
    this.activeDemoId = null
    this.activeDemoSource = null

    this.handleServerEvent = ({expanded_code: expandedCode}) => {
      this.replaceEditorContents(this.expandedEditor, expandedCode)
    }
    this.handleSourceEvent = ({source_code: sourceCode, example_id: exampleId}) => {
      if (exampleId) {
        this.activeDemoId = exampleId
        this.activeDemoSource = sourceCode
        this.updateDemoButtons()
      }

      const existing = this.sourceEditor.state.doc.toString()

      if (existing === sourceCode) {
        return
      }

      this.skipNextSourcePush = true
      this.replaceEditorContents(this.sourceEditor, sourceCode)
    }

    this.sourceEditor = this.buildSourceEditor(this.sourceInitial?.value || "")
    this.expandedEditor = this.buildExpandedEditor(this.expandedInitial?.value || "")

    this.strategyChangedHandler = () => this.pushSourceChange()
    this.vimChangedHandler = () => this.configureVimMode(this.vimToggle.checked)
    this.copySourceHandler = () => this.copyEditorContents(this.sourceEditor, this.copySourceButton)
    this.copyExpandedHandler = () =>
      this.copyEditorContents(this.expandedEditor, this.copyExpandedButton)
    this.demoButtonHandler = event => this.handleDemoButtonClick(event)

    this.strategySelect.addEventListener("change", this.strategyChangedHandler)
    this.vimToggle.addEventListener("change", this.vimChangedHandler)
    this.copySourceButton?.addEventListener("click", this.copySourceHandler)
    this.copyExpandedButton?.addEventListener("click", this.copyExpandedHandler)
    this.demoButtons.forEach(button => {
      button.addEventListener("click", this.demoButtonHandler)
    })
    this.configureVimMode(this.vimToggle.checked)

    this.handleEvent("expanded_code_updated", this.handleServerEvent)
    this.handleEvent("source_code_updated", this.handleSourceEvent)
  },

  destroyed() {
    clearTimeout(this.pushTimer)

    if (this.strategySelect && this.strategyChangedHandler) {
      this.strategySelect.removeEventListener("change", this.strategyChangedHandler)
    }

    if (this.vimToggle && this.vimChangedHandler) {
      this.vimToggle.removeEventListener("change", this.vimChangedHandler)
    }

    if (this.copySourceButton && this.copySourceHandler) {
      this.copySourceButton.removeEventListener("click", this.copySourceHandler)
    }

    if (this.copyExpandedButton && this.copyExpandedHandler) {
      this.copyExpandedButton.removeEventListener("click", this.copyExpandedHandler)
    }

    if (this.demoButtons && this.demoButtonHandler) {
      this.demoButtons.forEach(button => {
        button.removeEventListener("click", this.demoButtonHandler)
      })
    }

    if (this.sourceEditor) {
      this.sourceEditor.destroy()
    }

    if (this.expandedEditor) {
      this.expandedEditor.destroy()
    }
  },

  buildSourceEditor(initialCode) {
    return new EditorView({
      state: EditorState.create({
        doc: initialCode,
        extensions: [
          basicSetup,
          elixir(),
          oneDark,
          EditorView.lineWrapping,
          this.vimCompartment.of([]),
          EditorView.updateListener.of(update => {
            if (update.docChanged) {
              if (this.skipNextSourcePush) {
                this.skipNextSourcePush = false
                return
              }

              this.clearActiveDemoIfUserChanged(update.state.doc.toString())
              clearTimeout(this.pushTimer)
              this.pushTimer = setTimeout(() => this.pushSourceChange(), SOURCE_UPDATE_DEBOUNCE_MS)
            }
          })
        ]
      }),
      parent: this.sourceEditorHost
    })
  },

  buildExpandedEditor(initialCode) {
    return new EditorView({
      state: EditorState.create({
        doc: initialCode,
        extensions: [
          basicSetup,
          elixir(),
          oneDark,
          EditorState.readOnly.of(true),
          EditorView.editable.of(false),
          EditorView.lineWrapping
        ]
      }),
      parent: this.expandedEditorHost
    })
  },

  pushSourceChange() {
    const strategy = this.strategySelect.value
    const sourceCode = this.sourceEditor.state.doc.toString()

    this.pushEvent("source_changed", {
      source_code: sourceCode,
      strategy
    })
  },

  configureVimMode(enabled) {
    this.sourceEditor.dispatch({
      effects: this.vimCompartment.reconfigure(enabled ? vim() : [])
    })
  },

  copyEditorContents(editor, button) {
    if (!editor || !button) {
      return
    }

    const content = editor.state.doc.toString()

    this.writeToClipboard(content)
      .then(() => this.setCopyState(button, "copied"))
      .catch(() => this.setCopyState(button, "failed"))
  },

  writeToClipboard(text) {
    if (navigator?.clipboard?.writeText) {
      return navigator.clipboard.writeText(text)
    }

    return new Promise((resolve, reject) => {
      try {
        const textarea = document.createElement("textarea")
        textarea.value = text
        textarea.setAttribute("readonly", "")
        textarea.style.position = "fixed"
        textarea.style.top = "-1000px"
        textarea.style.opacity = "0"
        document.body.appendChild(textarea)
        textarea.focus()
        textarea.select()
        const successful = document.execCommand("copy")
        document.body.removeChild(textarea)
        successful ? resolve() : reject(new Error("Copy failed"))
      } catch (error) {
        reject(error)
      }
    })
  },

  setCopyState(button, state) {
    if (!button) {
      return
    }

    if (button.copyResetTimeout) {
      clearTimeout(button.copyResetTimeout)
    }

    button.dataset.copyState = state

    const label = button.querySelector("[data-role='copy-label']")
    if (label) {
      label.textContent = state === "copied" ? "Copied" : "Failed"
    }

    button.copyResetTimeout = setTimeout(() => this.resetCopyState(button), 1600)
  },

  resetCopyState(button) {
    if (!button) {
      return
    }

    if (button.copyResetTimeout) {
      clearTimeout(button.copyResetTimeout)
    }

    delete button.dataset.copyState

    const label = button.querySelector("[data-role='copy-label']")
    if (label) {
      label.textContent = "Copy"
    }
  },

  replaceEditorContents(editor, content) {
    const existing = editor.state.doc.toString()

    if (existing === content) {
      return
    }

    editor.dispatch({
      changes: {
        from: 0,
        to: editor.state.doc.length,
        insert: content
      }
    })
  },

  handleDemoButtonClick(event) {
    const button = event.currentTarget
    const exampleId = button?.dataset?.exampleId

    if (!exampleId) {
      return
    }

    this.activeDemoId = exampleId
    this.activeDemoSource = null
    this.updateDemoButtons()
    this.scrollToSourcePanel()
  },

  updateDemoButtons() {
    if (!this.demoButtons) {
      return
    }

    this.demoButtons.forEach(button => {
      if (button.dataset.exampleId === this.activeDemoId) {
        button.dataset.demoState = "active"
        button.setAttribute("aria-pressed", "true")
      } else {
        delete button.dataset.demoState
        button.setAttribute("aria-pressed", "false")
      }
    })
  },

  clearActiveDemoIfUserChanged(nextDoc) {
    if (!this.activeDemoId) {
      return
    }

    if (!this.activeDemoSource) {
      this.activeDemoId = null
      this.updateDemoButtons()
      return
    }

    if (nextDoc === this.activeDemoSource) {
      return
    }

    this.activeDemoId = null
    this.activeDemoSource = null
    this.updateDemoButtons()
  },

  scrollToSourcePanel() {
    if (!this.sourcePanel) {
      return
    }

    this.sourcePanel.scrollIntoView({behavior: "smooth", block: "start"})
  }
}

export default MacroPlayground
