class Dhrlang < Formula
  desc "Programming language with Hindi-inspired keywords - हिंदी में प्रोग्रामिंग भाषा"
  homepage "https://github.com/dhruv-15-03/DhrLang"
  url "https://github.com/dhruv-15-03/DhrLang/releases/download/v4.0.0/DhrLang.jar"
  sha256 "c1e62cfa6bb037cb7646743114adf27c21ee5b908b5154e99caac4204be02cd9"
  license "MIT"
  version "4.0.0"

  depends_on "openjdk@17"

  def install
    libexec.install "DhrLang.jar"
    (bin/"dhrlang").write <<~EOS
      #!/bin/bash
      exec "#{Formula["openjdk@17"].opt_bin}/java" -jar "#{libexec}/DhrLang.jar" "$@"
    EOS
  end

  test do
    (testpath/"test.dhr").write <<~EOS
      class Main {
        static kaam main() {
          printLine("Hello DhrLang!");
        }
      }
    EOS
    assert_match "Hello DhrLang!", shell_output("#{bin}/dhrlang #{testpath}/test.dhr")
  end
end
