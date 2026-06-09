class Gigaflow < Formula
  include Language::Python::Virtualenv

  desc "Connect agent traces to GigaFlow and analyze them"
  homepage "https://gigaflow.io"
  url "https://files.pythonhosted.org/packages/43/b3/78d7709fb1a2c27bd5d83e79a87c660693188e74472a669c3009d7c8eecb/gigaflow-0.4.3.tar.gz"
  sha256 "aa692468571f14ad4a232ea899b29c935fe140cdfa838f8e8a9f6b8f8afec8a5"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage", shell_output("#{bin}/gigaflow --help")
  end
end
