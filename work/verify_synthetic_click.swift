import CoreGraphics
import Foundation

@main
enum VerifySyntheticClick {
    static func main() {
        let marker: Int64 = 0x475035303258
        for button: UInt32 in [2, 3, 4] {
            guard let (down, up) = SyntheticClick.events(
                button: button,
                at: CGPoint(x: 10, y: 20),
                marker: marker
            ) else {
                fatalError("could not build click events for button \(button)")
            }
            precondition(down.type == .otherMouseDown && up.type == .otherMouseUp)
            for event in [down, up] {
                precondition(event.getIntegerValueField(.mouseEventButtonNumber) == Int64(button))
                precondition(event.getIntegerValueField(.mouseEventClickState) == 1,
                             "button \(button) click count must be 1 or apps ignore the click")
                precondition(event.getIntegerValueField(.eventSourceUserData) == marker)
                precondition(event.location == CGPoint(x: 10, y: 20))
            }
        }
        print("synthetic click: down/up, button number, click count 1, marker")
    }
}
