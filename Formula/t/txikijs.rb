class Txikijs < Formula
  desc "Tiny JavaScript runtime"
  homepage "https://txikijs.org"
  # pull from git tag to get submodules
  url "https://github.com/saghul/txiki.js.git",
    tag:      "v26.3.0",
    revision: "9419f742e0c0470af500a4513ad4f529937d4fe7"
  license "MIT"
  head "https://github.com/saghul/txiki.js.git", branch: "master"

  depends_on "cmake" => :build
  # txiki.js builds WAMR with SIMD support, which requires SIMDe via FetchContent
  depends_on "simde" => :build

  uses_from_macos "libffi"

  def install
    system "cmake", "-S", ".", "-B", "build",
           "-DFETCHCONTENT_SOURCE_DIR_SIMDE=#{Formula["simde"].opt_prefix}",
           *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/tjs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tjs --version")
    assert_equal "hello", shell_output("#{bin}/tjs eval \"console.log('hello')\"").strip
  end
end
