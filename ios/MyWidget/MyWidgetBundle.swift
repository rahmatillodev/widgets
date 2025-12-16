//
//  MyWidgetBundle.swift
//  MyWidget
//
//  Created by Ahsan Labs on 15/12/25.
//

import WidgetKit
import SwiftUI

@main
struct MyWidgetBundle: WidgetBundle {
    var body: some Widget {
        MyWidget()
        MyWidgetControl()
        MyWidgetLiveActivity()
    }
}
