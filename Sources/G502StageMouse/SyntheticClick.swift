import CoreGraphics

enum SyntheticClick {
    static func events(button: UInt32, at location: CGPoint, marker: Int64) -> (down: CGEvent, up: CGEvent)? {
        guard let mouseButton = CGMouseButton(rawValue: button),
              let down = CGEvent(
                mouseEventSource: nil,
                mouseType: .otherMouseDown,
                mouseCursorPosition: location,
                mouseButton: mouseButton
              ),
              let up = CGEvent(
                mouseEventSource: nil,
                mouseType: .otherMouseUp,
                mouseCursorPosition: location,
                mouseButton: mouseButton
              ) else {
            return nil
        }
        for event in [down, up] {
            event.setIntegerValueField(.eventSourceUserData, value: marker)
            event.setIntegerValueField(.mouseEventButtonNumber, value: Int64(button))
            event.setIntegerValueField(.mouseEventClickState, value: 1)
        }
        return (down, up)
    }
}
