# Written by each Y’all Road release. Changes made here are overwritten by the next one.
class YallroadCli < Formula
  desc "Compare and merge files, folders and tables on the command-line"
  homepage "https://yallroad.com/"
  version "1.2.0"
  license :cannot_represent

  livecheck do
    skip "Updated by each release"
  end

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.2.0/yallroad-cli-osx-arm64.tar.gz"
      sha256 "fb3d687fda3d62c4fc410c8ab40d58203accef16641923907e2ef5e56d472efe"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.2.0/yallroad-cli-osx-x64.tar.gz"
      sha256 "060b0b81e0c621cbaad8322d0eb579f5fb24a21642af4667363ce64f4ca47889"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.2.0/yallroad-cli-linux-arm64.tar.gz"
      sha256 "56b29a5ef9c610767f0f770799352e555bfe9bcc28d411deb6a8c7fe6c9879bd"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.2.0/yallroad-cli-linux-x64.tar.gz"
      sha256 "5119bd79d7d424550b7bc0fb5ff3d0318d538b26e6e50df7907f935c3da7c0dc"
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
