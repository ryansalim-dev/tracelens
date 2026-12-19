import Testing
import TraceLensCore

/// Times in the app (Hang starts, Scope windows, the Scope fields) read from one formatter, so they agree everywhere.
@Suite("Seconds formatting")
struct SecondsFormattingTests {
    @Test func nanosecondsReadAsSecondsToTheMillisecond() {
        #expect(Formatting.seconds(5_899_000_000) == "5.899")
        #expect(Formatting.seconds(9_000_000_000) == "9.000")
        #expect(Formatting.seconds(0) == "0.000")
        #expect(Formatting.seconds(11_213_600_000) == "11.214")
    }

    @Test func typedSecondsParseToNanosecondsWithoutFloatingPointDrift() {
        #expect(Formatting.nanoseconds(parsingSeconds: "5.2") == 5_200_000_000)
        #expect(Formatting.nanoseconds(parsingSeconds: " 8.387 ") == 8_387_000_000)
        #expect(Formatting.nanoseconds(parsingSeconds: "5,25") == 5_250_000_000)
    }

    @Test func emptyNegativeOrNonNumericTextIsNotATime() {
        #expect(Formatting.nanoseconds(parsingSeconds: "") == nil)
        #expect(Formatting.nanoseconds(parsingSeconds: "-1") == nil)
        #expect(Formatting.nanoseconds(parsingSeconds: "soon") == nil)
    }
}
