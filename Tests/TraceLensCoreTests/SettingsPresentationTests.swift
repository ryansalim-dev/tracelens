import Testing
import TraceLensCore

@Suite("Settings: module prefix lists typed as comma-separated text")
struct ModulePrefixListTests {
    @Test func parsesCommaSeparatedTextTrimmingSpacesAndDroppingEmpties() {
        #expect(ModulePrefixList.parse(" MyAppCore, MyAppUI ,, ,Firebase") == ["MyAppCore", "MyAppUI", "Firebase"])
        #expect(ModulePrefixList.parse("") == [])
    }
}

extension ModulePrefixListTests {
    @Test func showsPrefixesAsCommaSeparatedTextThatParsesBackUnchanged() {
        #expect(ModulePrefixList.text(["MyAppCore", "Firebase"]) == "MyAppCore, Firebase")
        #expect(ModulePrefixList.text([]) == "")
        #expect(ModulePrefixList.parse(ModulePrefixList.text(["A", "B"])) == ["A", "B"])
    }
}

@Suite("Settings: CLI & Agent Skill link rows")
struct CLILinkPresentationTests {
    @Test func installedLinkReadsAsHealthyWithTheLinkPathAsDetail() {
        let row = CLILinkPresentation(link: "~/.local/bin/tracelens", state: .installed)
        #expect(row.summary == "Installed")
        #expect(row.tone == .positive)
        #expect(row.detail == "~/.local/bin/tracelens")
    }

    @Test func brokenLinkNamesTheMissingDestinationAndTheFix() {
        let row = CLILinkPresentation(link: "~/.local/bin/tracelens", state: .broken(destination: "/Old/TraceLens.app/x"))
        #expect(row.summary == "Broken link")
        #expect(row.tone == .severe)
        #expect(row.detail == "~/.local/bin/tracelens → /Old/TraceLens.app/x (missing). Re-install to fix.")
    }

    @Test func missingLinksAreNeutralAndProblemsAreSevere() {
        #expect(CLILinkPresentation(link: "l", state: .notInstalled).tone == .info)
        #expect(CLILinkPresentation(link: "l", state: .notBundled).summary == "Not bundled yet")
        #expect(CLILinkPresentation(link: "l", state: .occupied).detail == "l is a real file; move it away to install.")
        #expect(CLILinkPresentation(link: "l", state: .differentApp(destination: "/B.app")).tone == .severe)
    }
}
