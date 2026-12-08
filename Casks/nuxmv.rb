cask "nuxmv" do
  version "2.1.0"
  sha256 "dc0a1710f0ae9f36e16238d40b35dcf66f823d357013bd2e74c09f6e9b9c6dd5"

  url "https://nuxmv.fbk.eu/theme/download.php?file=nuXmv-#{version}-macos-universal.tar.xz"
  name "nuXmv"
  desc "A new symbolic model checker for the analysis of synchronous finite-state and infinite-state systems"
  homepage "https://nuxmv.fbk.eu/"

  livecheck do
    url "https://nuxmv.fbk.eu/download.html"
    regex(/Version\s+(\d+(?:\.\d+)+).+?Mac\s*OS\s*X:\s*<[^>]*macos-universal/i)
    strategy :page_match
  end

  # Wrapper that sets NUXMV_LIBRARY_PATH before running the real executable
  command_wrapper "nuXmv",
                  executable: "#{staged_path}/nuXmv-#{version}-macos-universal/bin/nuXmv",
                  env:        { NUXMV_LIBRARY_PATH: "#{staged_path}/nuXmv-#{version}-macos-universal/share/nuxmv" }

  caveats <<~EOS
    • License: nuXmv is provided for non-commercial / academic use only.
      See: https://nuxmv.fbk.eu/license.html

    • A wrapper named 'nuXmv' is installed to set NUXMV_LIBRARY_PATH for you.
      Run: nuXmv -h

    • Examples & docs:
      #{staged_path}/nuXmv-#{version}-macos-universal/examples
      #{staged_path}/nuXmv-#{version}-macos-universal/doc/user-man/nuxmv.pdf
  EOS
end
