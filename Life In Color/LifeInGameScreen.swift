import Foundation
import SwiftUI

struct LifeInEntryScreen: View {
    @StateObject private var loader: LifeInWebLoader

    init(loader: LifeInWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            ZStack {
                LifeInWebViewBox(loader: loader)
            }
            .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                LifeInProgressIndicator(value: percent)
            case .failure(let err):
                LifeInErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                LifeInOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct LifeInProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            LifeInLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct LifeInErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct LifeInOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
