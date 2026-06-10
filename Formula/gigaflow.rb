class Gigaflow < Formula
  include Language::Python::Virtualenv

  desc "Connect agent traces to GigaFlow and analyze them"
  homepage "https://gigaflow.io"
  url "https://files.pythonhosted.org/packages/75/bb/9ed100010cac6325a5007bd19b0e4c470d03f93bfe220493041d770a829a/gigaflow-0.5.0.tar.gz"
  sha256 "76bf81e40e448a0ef4fc65b32007e23f049674298226f145be9aa67538facac5"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage", shell_output("#{bin}/gigaflow --help")
  end
end
