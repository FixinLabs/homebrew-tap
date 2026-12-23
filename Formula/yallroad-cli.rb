# Written by each Y’all Road release. Changes made here are overwritten by the next one.
class YallroadCli < Formula
  desc "Compare and merge files, folders and tables on the command-line"
  homepage "https://yallroad.com/"
  version "1.3.0"
  license :cannot_represent

  livecheck do
    skip "Updated by each release"
  end

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.3.0/yallroad-cli-osx-arm64.tar.gz"
      sha256 "21da7d6cfdf333f6bab1e6f1876003f9a15b8f27145461bfba010dfa27b3c288"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.3.0/yallroad-cli-osx-x64.tar.gz"
      sha256 "baf70fd1ef6e52ffdc29d0f55d1f9373479d7b4496673f4097d65c9dadd2b2af"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.3.0/yallroad-cli-linux-arm64.tar.gz"
      sha256 "bddd75f5d8719eaa2f9703657eadf1f0f1db2e8f98da0b3579a30fc67fe0de5a"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.3.0/yallroad-cli-linux-x64.tar.gz"
      sha256 "9a1f7f5aaed424db85ecbd1b14e8486418fc7edfeb7667b77c3885ce6629bd78"
    end
  end

  def install
    bin.install "yallroad"
    bin.install_symlink "yallroad" => "yr"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    <<~EOS
      Homebrew can't undo what you turn on with these commands. Before you uninstall, run:
        yallroad git uninstall
        yallroad agents skill uninstall
    EOS
  end

  test do
    (testpath/"old.txt").write "one\ntwo\n"
    (testpath/"new.txt").write "one\nthree\n"
    assert_match version.to_s, shell_output("#{bin}/yallroad version")
    assert_match "three", shell_output("#{bin}/yallroad diff --exit-codes standard old.txt new.txt", 1)
    system bin/"yr", "diff", "old.txt", "old.txt"
  end
end
