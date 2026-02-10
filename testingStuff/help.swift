import Foundation
import MLXLLM
import MLXLMCommon

func runModel() async -> String {
    do {
        let container = try await LLMModelFactory.shared.loadContainer(
            configuration: LLMRegistry.phi3_5_4bit
        )

        let session = ChatSession(container)

        let answer1 = try await session.respond(to: "What are two things to see in San Francisco?")
        let answer2 = try await session.respond(to: "How about a great place to eat?")

        let combined = """
        Answer 1: \(answer1)
        Answer 2: \(answer2)
        """
    
        return combined

    } catch {
        print("Error loading or running the model:", error)
        return "Error: \(error)"
    }
}
