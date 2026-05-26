# Fritzing formula — WORK IN PROGRESS
#
# Status:        not yet building
# Maintainer:    YOU (replace this line)
# Upstream:      https://github.com/fritzing/fritzing-app
#
# Before this can build you need to:
#   1. Get a clean Qt6 build of Fritzing working on your local fork
#   2. Update the `url` below to point at a tagged release on your fork
#      (or a stable upstream tag once Qt6 lands upstream)
#   3. Compute the real sha256 with: shasum -a 256 <downloaded-tarball>
#   4. Verify `depends_on` covers everything the build actually needs
#   5. Adjust `def install` to match Fritzing's real build commands
#
class Fritzing < Formula
  desc "Electronics design with breadboard, schematic, and PCB views"
  homepage "https://fritzing.org/"

  # PLACEHOLDER: replace with your fork's tagged release tarball
  url "https://github.com/REPLACE_ME/fritzing-app/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "REPLACE_WITH_REAL_SHA256_FROM_shasum_-a_256"
  license "GPL-3.0-or-later"
  head "https://github.com/fritzing/fritzing-app.git", branch: "develop"

  # Build dependencies — adjust as the real build reveals what's missing
  depends_on "cmake" => :build       # if Fritzing's build system is migrated to cmake
  depends_on "qt"                    # Qt6 from homebrew/core
  depends_on "boost"                 # Fritzing uses boost

  # Fritzing's parts library lives in a separate repo; the build needs it.
  # Either declare it as a resource here, or rely on submodule init in the
  # tarball if your tagged release includes a vendored copy.
  resource "fritzing-parts" do
    url "https://github.com/fritzing/fritzing-parts/archive/refs/heads/develop.tar.gz"
    sha256 "REPLACE_WITH_REAL_SHA256"
  end

  def install
    # PLACEHOLDER — Fritzing's real build is qmake-based at time of writing.
    # If you port to cmake, this block is much cleaner.
    #
    # Rough sketch of what needs to happen:
    #   1. Extract parts resource into the source tree
    #   2. Run qmake (or cmake) with appropriate Qt prefix
    #   3. Build
    #   4. Assemble the .app bundle and move it to prefix
    #
    # Example qmake-based flow (NEEDS VERIFICATION):
    #
    #   resource("fritzing-parts").stage do
    #     cp_r ".", buildpath/"parts"
    #   end
    #
    #   system "qmake", "phoenix.pro", "QMAKE_APPLE_DEVICE_ARCHS=#{Hardware::CPU.arch}"
    #   system "make", "-j#{ENV.make_jobs}"
    #
    #   prefix.install "Fritzing.app"
    #   bin.write_exec_script "#{prefix}/Fritzing.app/Contents/MacOS/Fritzing"

    odie "Build not yet implemented — see comments above"
  end

  test do
    # Once it builds, replace with a real smoke test, e.g. checking --version
    assert_match "Fritzing", shell_output("#{bin}/Fritzing --version", 2)
  end
end
