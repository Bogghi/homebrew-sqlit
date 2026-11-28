class Sqlit < Formula
  desc "User-friendly TUI for SQL databases"
  homepage "https://github.com/Maxteabag/sqlit"
  url "https://files.pythonhosted.org/packages/15/de/15941169439b5d66d31581795558dd0bcbca619b3e161df597dc6f8cbcbc/sqlit_tui-1.7.0.tar.gz"
  sha256 "6d899c02aeded27b7505716c4d5a08ec615996b18d3875b4d515e29ebe726aca"
  license "MIT"

  depends_on "python@3.13"

  def install
    # Prebuilt wheels: the dependency tree includes pyarrow, which is impractical to build from source.
    venv = libexec
    system formula_opt_bin("python@3.13")/"python3.13", "-m", "venv", venv
    system venv/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink venv/"bin/sqlit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sqlit --version")
  end
end
