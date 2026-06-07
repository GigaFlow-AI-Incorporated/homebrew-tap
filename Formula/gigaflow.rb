class Gigaflow < Formula
  include Language::Python::Virtualenv

  desc "GigaFlow CLI — connect traces to GigaFlow and analyze them"
  homepage "https://gigaflow.io"
  url "https://files.pythonhosted.org/packages/00/61/c09fe55d6d1f7a4d2454916f934eb3db213642b4a7f7a91f4a6a74cbe6ca/gigaflow-0.3.1.tar.gz"
  sha256 "047751b2f311050e8b7cc96f06cb6800f8a919dfe6e842664b59165f48d477f1"
  license "Apache-2.0"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage", shell_output("#{bin}/gigaflow --help")
  end
end
