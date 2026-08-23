class Kitten < Formula
  desc "CLI for scaffolding Kotlin projects and managing Gradle version-catalog dependencies"
  homepage "https://github.com/TENET-THEORY/kitten"
  url "https://github.com/TENET-THEORY/kitten/releases/download/v0.1.0/kitten-0.1.0.tar"
  sha256 "ca651041461756ff716a14577c4e2adcad3e5153c4e9412e32389f891e21a641"
  # No LICENSE file in the kitten repo yet; add one there and update this
  # formula once it exists.

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"kitten").write_env_script libexec/"bin/kitten", Language::Java.java_home_env("21")
  end

  test do
    assert_match "Usage: kitten", shell_output("#{bin}/kitten --help")
  end
end
