class Galette < Formula
  desc "GAL assembler, largely galasm-compatible"
  homepage "https://github.com/simon-frankau/galette"
  url "https://static.crates.io/crates/galette/galette-0.3.0.crate"
  sha256 "4bacf731bf0e2b11cef74a9454c3e073e737e1423c0b94958da9131dd40a09f5"
  license "MIT"
  head "https://github.com/simon-frankau/galette.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # Create a minimal test .pld file for GAL16V8
    (testpath/"test.pld").write <<~PLD
      GAL16V8
      TestGAL

      Clock  NC   NC   NC   NC   NC   NC   NC   NC   GND
      NC     NC   NC   NC   NC   NC   NC   NC   NC   VCC

      DESCRIPTION
      Test GAL for Homebrew formula verification
    PLD

    system bin/"galette", "test.pld"
    assert_predicate testpath/"test.jed", :exist?
  end
end
