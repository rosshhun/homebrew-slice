class Slice < Formula
    desc "Fast CLI tool for slicing text files with context awareness and smart buffering"
    homepage "https://github.com/rosshhun/slice"
    license "Apache-2.0"
    version "0.1.0"
  
    # MACOS ARM (M1/M2/M3)
    if OS.mac? && Hardware::CPU.arm?
      url "https://github.com/rosshhun/slice/releases/download/v0.1.0/slice-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab7182fdc5c33e48c04819b1d1bc723aaf4904f9341b7fa8ae611640be23d454"
  
    # MACOS INTEL
    elsif OS.mac? && Hardware::CPU.intel?
      url "https://github.com/rosshhun/slice/releases/download/v0.1.0/slice-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "050c56321b66d4deffe4e548370e721bf8320615812ca54ab919bc1c16a4a18e"
  
    # LINUX X64
    elsif OS.linux? && Hardware::CPU.intel?
      url "https://github.com/rosshhun/slice/releases/download/v0.1.0/slice-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35b42d04b0f49129f4ac07dfa25a76efd7ef632a2006b0d7f619d638e7c523a2"
  
    # LINUX ARM
    elsif OS.linux? && Hardware::CPU.arm?
      url "https://github.com/rosshhun/slice/releases/download/v0.1.0/slice-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2854fa60fe4df4c082a8bd861e2580b73242c6ed2329eebf0073026308b9918a"
    end
  
    def install
      bin.install "slice"
    end
  
    test do
      system "#{bin}/slice", "--help"
    end
  end