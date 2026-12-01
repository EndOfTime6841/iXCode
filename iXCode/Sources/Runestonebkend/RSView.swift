import Runestone
import SwiftUI
import TreeSitterSwiftRunestone

struct RSView: UIViewRepresentable {
    @Binding var text: String
    var theme: Theme = BasicCodeTheme()
    var languageMode: LanguageMode = TreeSitterLanguageMode(language: .swift)

    func makeUIView(context: Context) -> TextView {
        let textView = TextView()
        textView.editorDelegate = context.coordinator

        textView.showLineNumbers = true
        textView.lineSelectionDisplayType = .line
        textView.indentStrategy = .space(length: 4)
        textView.isLineWrappingEnabled = false

        textView.autocapitalizationType = .none
        textView.autocorrectionType = .no
        textView.smartQuotesType = .no
        textView.smartDashesType = .no

        textView.characterPairs = [
            BasicCharacterPair(leading: "{", trailing: "}"),
            BasicCharacterPair(leading: "[", trailing: "]"),
            BasicCharacterPair(leading: "(", trailing: ")"),
            BasicCharacterPair(leading: "\"", trailing: "\"")
        ]

        textView.inputAccessoryView = makeKeyboardToolbar(for: textView)

        let state = TextViewState(
            text: text,
            theme: theme,
            languageMode: languageMode
        )
        textView.setState(state)
        return textView
    }

    func updateUIView(_ uiView: TextView, context: Context) {
        context.coordinator.parent = self

        if uiView.text != text {
            let selectedRange = uiView.selectedRange
            let state = TextViewState(
                text: text,
                theme: theme,
                languageMode: languageMode
            )
            uiView.setState(state)

            if let selectedRange {
                let maxLocation = (text as NSString).length
                let clampedLocation = min(selectedRange.location, maxLocation)
                let clampedLength = min(selectedRange.length, max(0, maxLocation - clampedLocation))
                uiView.selectedRange = NSRange(location: clampedLocation, length: clampedLength)
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    private func makeKeyboardToolbar(for textView: TextView) -> UIToolbar {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let shortcuts = ["{", "}", "(", ")", "[", "]", "\"", ";", ".", "=", "->", "+", "-", "*", "/", "%", "&", "|", "^", "!", "~", "<", ">", "?", ":", ",", "n\n\"", "t\n\t", "r\n\r"]
        let actionItems: [UIBarButtonItem] = shortcuts.map { symbol in
            let action = UIAction(title: symbol) { [weak textView] _ in
                textView?.insertText(symbol)
            }
            return UIBarButtonItem(primaryAction: action)
        }

        let doneAction = UIAction { [weak textView] _ in
            textView?.resignFirstResponder()
        }
        let doneItem = UIBarButtonItem(primaryAction: doneAction)
        let flexSpace = UIBarButtonItem(systemItem: .flexibleSpace)

        toolbar.items = actionItems + [flexSpace, doneItem]
        return toolbar
    }

    final class Coordinator: NSObject, TextViewDelegate {
        var parent: RSView

        init(_ parent: RSView) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: TextView) {
            if parent.text != textView.text {
                parent.text = textView.text
            }
        }
    }
}

struct BasicCodeTheme: Theme {
    var font: UIFont = .monospacedSystemFont(ofSize: 14, weight: .regular)
    var textColor: UIColor = .label
    var gutterBackgroundColor: UIColor = .secondarySystemBackground
    var gutterHairlineColor: UIColor = .separator
    var lineNumberColor: UIColor = .secondaryLabel
    var lineNumberFont: UIFont = .monospacedSystemFont(ofSize: 12, weight: .regular)
    var selectedLineBackgroundColor: UIColor = .secondarySystemFill
    var selectedLinesLineNumberColor: UIColor = .label
    var selectedLinesGutterBackgroundColor: UIColor = .tertiarySystemFill
    var invisibleCharacterColor: UIColor = .tertiaryLabel
    var pageGuideHairlineColor: UIColor = .separator
    var pageGuideBackgroundColor: UIColor = .secondarySystemBackground
    var markedTextBackgroundColor: UIColor = .systemYellow.withAlphaComponent(0.25)
    var markedTextBackgroundCornerRadius: CGFloat = 3

    func textColor(for highlightName: String) -> UIColor? {
        switch highlightName {
        case "keyword":
            return .systemPink
        case "string":
            return .systemRed
        case "comment":
            return .systemGreen
        case "number":
            return .systemBlue
        case "type":
            return .systemTeal
        default:
            return nil
        }
    }

    func font(for highlightName: String) -> UIFont? {
        nil
    }

    func shadow(for highlightName: String) -> NSShadow? {
        nil
    }
}

