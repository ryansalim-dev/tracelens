import Foundation
import TraceLensCLI

let result = await TraceLensCLI.run(Array(CommandLine.arguments.dropFirst()), dependencies: .live())
FileHandle.standardOutput.write(Data(result.stdout.utf8))
FileHandle.standardError.write(Data(result.stderr.utf8))
exit(result.exitCode)
