//
//  ContentViewModel.swift
//  ObjectDetector
//
//

import Foundation
import SwiftUI
import Vision

@Observable
class ContentViewModel {
    
    var imageAnalysisRequest : VNCoreMLRequest?
    var detection: String = "No Image Detected"
    init() {
        let config = MLModelConfiguration()
        guard let resnet = try? Resnet50(configuration: config) else {return}
        let resnetModel = resnet.model
        guard let resnetVNCoreMLModel = try? VNCoreMLModel(for: resnetModel) else {return}
        self.imageAnalysisRequest = VNCoreMLRequest(model: resnetVNCoreMLModel) { request , error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            self.process(request: request)
        }
    }
    
    
    func detectObject(image:UIImage) {
        detection = ""
        guard let ciImage = CIImage(image: image) else {
            return
        }
      
        let handler = VNImageRequestHandler(ciImage: ciImage)
        guard let imageAnalysisRequest = imageAnalysisRequest else {return}
        
        do{
            try handler.perform([imageAnalysisRequest])
        } catch{
            
        }
    }
    func process(request: VNRequest) {
        guard let results = request.results as? [VNClassificationObservation], let dominentResult = results.first else{
            return
        }
        detection = "\(Int(dominentResult.confidence * 100))% \(dominentResult.identifier)"
        
    }
}
