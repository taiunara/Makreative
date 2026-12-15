//
//  Background 2.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 08/12/26.
//


//
//  PBackground.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 08/12/26.
//


//
//  Background.swift
//  Makreative
//
//  Created by Tainara Nascimento on 04/12/26.
//


import SwiftUI

struct Manequim: View {
    let skin: String
    let eye: String?
    let blush: String?
    let lip: String?    

    var body: some View {
        Image(skin)
            .resizable()
            .scaledToFit()
            .overlay {
                GeometryReader { geo in
                    let faceWidth = geo.size.width

                    ZStack {
                        if let eye {
                            Image(eye)
                                .resizable()
                                .scaledToFit()
                                .frame(width: faceWidth * 0.95)
                                .offset(y: -faceWidth * 0.24)
                                .id(eye)
                                .transition(.scale(scale: 0.85).combined(with: .opacity))
                        }

                        if let blush {
                            Image(blush)
                                .resizable()
                                .scaledToFit()
                                .frame(width: faceWidth * 0.70)
                                .offset(y: -faceWidth * 0.08)
                                //.blur(radius: 10)
                                .id(blush)
                               // .transition(.scale(scale: 0.1).combined(with: .opacity))
                        }

                        if let lip {
                            Image(lip)
                                .resizable()
                                .scaledToFit()
                                .frame(width: faceWidth * 0.19)
                                .offset(y: faceWidth * 0.05)
                                .blur(radius: 2)
                                .id(lip)
                                .transition(.scale(scale: 0.55).combined(with: .opacity))
                        }
                    }
                    .frame(width: geo.size.width, height: geo.size.height)
                }
            }
            .frame(maxWidth: 750)
            .scaleEffect(1.2)
            .offset(y: 50)


    }
}

#Preview {
    Manequim(skin: "Manequim03", eye: "Eye08", blush: "Blush08  ", lip: "Lip08")
}
