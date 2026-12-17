# Written by each Y’all Road release. Changes made here are overwritten by the next one.
class YallroadCli < Formula
  desc "Compare and merge files, folders and tables on the command-line"
  homepage "https://yallroad.com/"
  version "1.2.1"
  license :cannot_represent

  livecheck do
    skip "Updated by each release"
  end

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.2.1/yallroad-cli-osx-arm64.tar.gz"
      sha256 "e6203a274bd7dd3b3adaf0070c18a13b20f7008ed8f2320035a40caa9e74d5cf"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.2.1/yallroad-cli-osx-x64.tar.gz"
      sha256 "a9b3005ffc6efe0cbae1ced755d3e82a2e5c5959dbd4e8329e1566d45b72a96f"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.yallroad.com/yallroad/1.2.1/yallroad-cli-linux-arm64.tar.gz"
      sha256 "6c4daa0e09d7fcbc930aabb349d55e2543f0947f56c56487b13e3a935c85eb99"
    end
    on_intel do
      url "https://downloads.yallroad.com/yallroad/1.2.1/yallroad-cli-linux-x64.tar.gz"
      sha256 "629bc4a9c5aacac93102d200f1f36c870bf4e13c4c671c5749ec012027b6f30a"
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
