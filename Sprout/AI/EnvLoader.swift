//
//  EnvLoader.swift
//  Sprout
//
//  Created by Sahil Prasad on 01/12/26.
//

import Foundation

enum EnvLoader{
    
    //ek baar '.env' parse krke memory mein cache rakhta h so that baar-baar disk read krna na pde
    private static let cachedValues:[String:String] = loadEnv()
    
    static var openAIKey:String?{
        value(for: "OPEN_API_KEY")
    }
    
    static var googleAPIKey:String?{
        value(for:"GOOGLE_API_KEY") ?? value(for:"GEMINI_API_KEY")
    }
    
    static func value(for key:String) -> String?{
        if let envValue = ProcessInfo.processInfo.environment[key], !envValue.isEmpty{
            return envValue
        }
        return cachedValues[key]
    }
    
    //MARK: 1
    //phle env file ko dhundna h aur uska content nikalna h
    private static func readEnvFileContents() -> String?{
        
        if let bundleURL = Bundle.main.url(forResource: ".env", withExtension: nil), //.env file check krta h app folder m
           let content = try?String(contentsOf: bundleURL, encoding: .utf8){//bundle file pdhta h
            return content
        }
        
        if let bundleURL = Bundle.main.url(forResource: "env", withExtension: nil),
           let content = try?String(contentsOf: bundleURL, encoding: .utf8){
            return content
        }
        
        return nil
    }
    
    //MARK: 2
    //ab '.env' ki saari key KEY=value lines ko parse krke dictionary bnana h
    private static func loadEnv() -> [String:String]{
        var result:[String:String] = [:]
        guard let contents = readEnvFileContents() else{
            return result
        }
        for rawLine in contents.components(separatedBy: .newlines){
            let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
            if(line.isEmpty || line.hasPrefix("#")){
                continue
            }
            guard let equalsIndex = line.firstIndex(of: "=")else{
                continue
            }
            let key = line[..<equalsIndex].trimmingCharacters(in: .whitespacesAndNewlines)
            var value = line[line.index(after: equalsIndex)...].trimmingCharacters(in: .whitespacesAndNewlines)
            
            //agr value quotes ke andar h toh usko htana pdega
            if( (value.hasPrefix("\"") && value.hasSuffix("\"")) || (value.hasPrefix("'") && value.hasSuffix("'")) ){
                value = String(value.dropFirst().dropLast())
            }
            
            if !key.isEmpty && !value.isEmpty{
                result[key] = value
            }
        }
        return result
    }
    
    
}
