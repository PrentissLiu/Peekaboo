import PeekabooCLI

@main
@available(macOS 13.3, *)
struct Main {
    static func main() async {
        await runPeekabooCLI()
    }
}
