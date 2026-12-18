class KdstatemachineeditorQt6 < Formula
  desc "A Qt-based framework for creating Qt State Machine metacode using a graphical user interface"
  homepage "https://github.com/KDAB/KDStateMachineEditor"
  url "https://github.com/KDAB/KDStateMachineEditor/releases/download/v2.3.2/KDStateMachineEditor-2.3.2.tar.gz"
  sha256 "18939c1cc21ea6a8f5f59e950f15e123fa70e25067bea016b4e3bd5dd577b164"
  head "https://github.com/KDAB/KDStateMachineEditor.git"

  depends_on "qt@6" => "with-d-bus"
  depends_on "cmake" => :build
  depends_on "ninja" => :build

  depends_on "bison" => :build
  depends_on "graphviz"

  def install
    bison_bin = "#{HOMEBREW_PREFIX}/opt/bison/bin"
    ENV["PATH"] = "#{bison_bin}:#{ENV["PATH"]}"

    system "cmake", "-G", "Ninja", "-DKDSME_QT6=ON", "-DKDSME_INTERNAL_GRAPHVIZ=OFF", ".", *std_cmake_args
    system "ninja"
    system "ninja", "install"
  end

  test do
    system "ctest"
  end
end
