# Written by each Y’all Road release. Changes made here are overwritten by the next one.
class YallroadCli < Formula
  desc "Compare and merge files, folders and tables on the command-line"
  homepage "https://yallroad.com/"
  version "1.4.0"
  license :cannot_represent

  livecheck do
    skip "Updated by each release"
  end

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.4.0/yallroad-cli-osx-arm64.tar.gz"
      sha256 "cdbcb4e1fa9b892f169f61b91bc8413c58543a88404596fdf4c532dfe42d50e3"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.4.0/yallroad-cli-osx-x64.tar.gz"
      sha256 "8d47eea388b162b9291bc699becc92ceebe0d10b44384cbb7d26d0b7ad0ac39f"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.4.0/yallroad-cli-linux-arm64.tar.gz"
      sha256 "9ed897045dcbb6aa947ba3807cdc8da461e0914bc6d50f9f5124331e46c04637"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.4.0/yallroad-cli-linux-x64.tar.gz"
      sha256 "91263d151870737b206bebfcde785db17cd6f2aac3569c1d54b53d9524c54848"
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
