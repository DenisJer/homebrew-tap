class Warchief < Formula
  include Language::Python::Virtualenv

  desc "WoW-themed AI agent orchestration framework for Claude Code CLI"
  homepage "https://github.com/DenisJer/warchief"
  url "https://files.pythonhosted.org/packages/source/w/warchief-orchestrator/warchief_orchestrator-0.6.0.tar.gz"
  sha256 "b9cc3549c274211408b7a42d872a65b02ba695425e5b801f99bc1c74a688927e"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "warchief", shell_output("#{bin}/warchief version")
  end
end
