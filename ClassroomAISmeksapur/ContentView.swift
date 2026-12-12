import SwiftUI
import WebKit

struct ContentView: View {
    @State private var isLoading = true
    @State private var loadError: String? = nil
    
    // URL Aplikasi Manajemen Classroom AI (jamils80)
    private let targetURL = URL(string: "https://jamils80.github.io/manajemen-classroom-ai/")!
    private let driveLogoURL = URL(string: "https://drive.google.com/uc?export=view&id=1KZZymSyz_c9hLLoV2Rcx5_VrabMre6Db")!
    
    var body: some View {
        NavigationView {
            ZStack {
                ClassroomWebView(url: targetURL, isLoading: $isLoading, loadError: $loadError)
                    .edgesIgnoringSafeArea(.bottom)
                
                if isLoading {
                    VStack(spacing: 16) {
                        AsyncImage(url: driveLogoURL) { phase in
                            if let image = phase.image {
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 96, height: 96)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            } else {
                                Image("SchoolLogo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 96, height: 96)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            }
                        }
                        
                        Text("Manajemen Classroom AI")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text("SMK Negeri 1 Purwoasri • Kabupaten Kediri")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: Color(red: 0.12, green: 0.56, blue: 0.24)))
                            .scaleEffect(1.2)
                    }
                    .padding(28)
                    .background(.ultraThinMaterial)
                    .cornerRadius(24)
                    .shadow(radius: 12)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 8) {
                        AsyncImage(url: driveLogoURL) { phase in
                            if let image = phase.image {
                                image.resizable().scaledToFit().frame(width: 24, height: 24)
                            } else {
                                Image("SchoolLogo").resizable().scaledToFit().frame(width: 24, height: 24)
                            }
                        }
                        Text("Classroom AI • SMKN 1 Purwoasri")
                            .font(.subheadline.bold())
                    }
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ClassroomWebView: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    @Binding var loadError: String?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.websiteDataStore = .default()
        
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: url))
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {}
    
    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: ClassroomWebView
        
        init(_ parent: ClassroomWebView) {
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            parent.isLoading = true
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.isLoading = false
        }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
            parent.loadError = error.localizedDescription
        }
    }
}
