//// BenefitsLoader.swift
//import Foundation
//
//enum BenefitsLoader {
//    static func load() -> [Benefit] {
//        guard
//            let url = Bundle.main.url(forResource: "Benefits", withExtension: "json"),
//            let data = try? Data(contentsOf: url),
//            let resp = try? JSONDecoder().decode(BenefitsResponse.self, from: data)
//        else {
//            return []
//        }
//        return resp.benefits.map { $0.toModel() }
//    }
//}
