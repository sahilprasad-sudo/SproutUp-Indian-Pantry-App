//
//  LangChainCore.swift
//  Sprout
//
//  Created by Sahil Prasad on 01/12/26.
//

import Foundation

enum LLMProvider:String,CaseIterable,Identifiable,Sendable{
    case gemini = "Gemini"
    case openAI = "OpenAI"
    
    var id:String{
        rawValue
    }
    
    //model ka name
    var modelDisplayName:String{
        switch self{
        case .gemini:return "Gemini Model"
        case .openAI:return "GPT Model"
        }
    }
    
    //provider ke liye symbol icon
    var badgeIcon:String{
        switch self{
        case .gemini:return "sparkles"
        case .openAI:return "cpu"
        }
    }
    
    //phle check krte h ki provider ka API key .env m available h ya nhi
    var isConfigured:Bool{
        switch self{
        case .gemini:return EnvLoader.googleAPIKey != nil
        case .openAI:return EnvLoader.openAIKey != nil
        }
    }
}

enum AIError:LocalizedError{
    case missingAPIKey(LLMProvider)
    case invalidURL
    case networkingError(String)
    case decodingFailed(String)
    
    var errorDescription: String?{
        switch self{
        case .missingAPIKey(let provider):
            let keyName = provider == .gemini ? "GOOGLE_API_KEY" : "OPEN_API_KEY"
            return "\(provider.rawValue) API key is missing!"
        case .invalidURL:
            return "Invalid API Endpoint!"
        case .networkingError(let message):
            return message
        case .decodingFailed(let detail):
            return "Could not parse AI response: \(detail)"
        }

    }
}

struct promptTemplate:Sendable{
    let template:String
    
    //variables dictionary ko template m inject krna
    func format(_ variables:[String:String])->String{
        var rendered = template
        for(key,value) in variables{
            rendered = rendered.replacingOccurrences(of: "{\(key)}", with: value)
        }
        return rendered
    }
}

protocol ChatModel:Sendable{
    var provider:LLMProvider{
        get
    }
    func invoke(systemPrompt:String,userPrompt:String) async throws -> String
}

struct jsonOutputParser<Output:Decodable>:Sendable{
    //raw text se fences hatana aur JSONDecoder se decode krna
    func parse(_ rawText:String)throws -> Output{
        let cleaned = stripMarkdownCodeFences(from: rawText)
        guard let data = cleaned.data(using: .utf8)else{
            throw AIError.decodingFailed("Empty UTF-8 response")
        }
        do {
            return try JSONDecoder().decode(Output.self, from: data)
            } catch {
            // Agar AI ne JSON ke aage-peeche extra text likh diya ho toh `{...}` slice nikal kar decode karta hai
            if let start = cleaned.firstIndex(of: "{"),
            let end = cleaned.lastIndex(of: "}") {
            let slice = String(cleaned[start...end])
            if let sliceData = slice.data(using: .utf8),
            let decoded = try? JSONDecoder().decode(Output.self, from: sliceData) {
            return decoded
            }
        }
        throw AIError.decodingFailed(error.localizedDescription)
            }
    }
    
    private func stripMarkdownCodeFences(from text:String) -> String{
        var trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if (trimmed.hasPrefix("```json")){
            trimmed = String(trimmed.dropFirst(7))
        }
        else if(trimmed.hasPrefix("```")){
            trimmed = String(trimmed.dropFirst(3))
        }
        if(trimmed.hasSuffix("```")){
            trimmed = String(trimmed.dropLast(3))
        }
        return trimmed.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}



