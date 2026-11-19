class Tocsmith < Formula
  include Language::Python::Virtualenv

  desc "Forge navigable, finished PDFs from printed tables of contents"
  homepage "https://github.com/SomerledDesign/TocSmith"
  url "https://github.com/SomerledDesign/TocSmith/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "595d9a24d334002c8d491aa815da079d811110dbf29d108e8ccac7ec0506a7a5"
  license "GPL-3.0-or-later"

  depends_on "python@3.14"

  resource "flit-core" do
    url "https://files.pythonhosted.org/packages/46/ef/34533186e76c526d9ec17a1ad9a10c7354cbfb20f51583cc36dfe4bdccd0/flit_core-4.0.2.tar.gz"
    sha256 "b6929defd93884b584d7c87829e0e7b5c26ed6be17b0b873979019314aa841c8"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/6d/44/f5da03a8ef95d369145c5bb53050e7877c9f3d312e128605fd9504829143/setuptools-84.0.0.tar.gz"
    sha256 "f4695c21257f0d9b537ec2692c941d02ee143b7cc1276941349a546573b2ef73"
  end

  resource "pypdf" do
    url "https://files.pythonhosted.org/packages/1e/e1/ec8f4d155c997c45917153a5521e60d6ee6389d68abdcbc8e44e564caffc/pypdf-6.21.4.tar.gz"
    sha256 "c8817e3f888d47a087872ded69812c1ef30cacb871d6e053e0c00bbaf0bc2163"
  end

  def install
    virtualenv_install_with_resources(start_with: ["flit-core", "setuptools"])
    man1.install "docs/tocsmith.1"
  end

  test do
    assert_match "TocSmith 1.1.1 (349)", shell_output("#{bin}/tocsmith --version")
    assert_path_exists man1/"tocsmith.1"

    system libexec/"bin/python", "-c", <<~PYTHON
      from pypdf import PdfWriter

      writer = PdfWriter()
      writer.add_blank_page(width=612, height=792)
      writer.write("blank.pdf")
    PYTHON

    output = shell_output("#{bin}/tocsmith blank.pdf")
    assert_match '"is_ocr_text_available": false', output
  end
end
