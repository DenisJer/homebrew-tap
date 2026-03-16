class Warchief < Formula
  include Language::Python::Virtualenv

  desc "WoW-themed AI agent orchestration framework for Claude Code CLI"
  homepage "https://github.com/DenisJer/warchief"
  url "https://files.pythonhosted.org/packages/source/w/warchief-orchestrator/warchief_orchestrator-0.2.1.tar.gz"
  sha256 "361e466595e85d39f9912f9f34de253fa9af214f774caed4792696a28c195ebf"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "warchief", shell_output("#{bin}/warchief version")
  end
end
