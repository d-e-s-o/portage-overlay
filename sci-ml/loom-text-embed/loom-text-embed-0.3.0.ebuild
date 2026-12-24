EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
LLVM_COMPAT=( 23 )
_HRX_REV="e2c41a720363911c04606ce0f4417e2d55630352"

inherit cmake llvm-r2 multilib python-any-r1

DESCRIPTION="Loom text model embedding runtime for gufo"
HOMEPAGE="https://github.com/ROCm/hrx-system"

# The dependency distfiles are named with hrx-deps.py's store_name()
# format so its rewrite mode can consume them directly from DISTDIR.
# The gufo files provide the embedding target, which is not in HRX itself.
SRC_URI="
	https://github.com/ROCm/hrx-system/archive/${_HRX_REV}.tar.gz -> ${P}.tar.gz
	https://github.com/google/benchmark/archive/refs/tags/v1.9.5.tar.gz -> 9631341c82bac4a288bef951f8b26b41f69021794184ece969f8473977eaa340-v1.9.5.tar.gz
	https://github.com/google/googletest/releases/download/v1.18.0/googletest-1.18.0.tar.gz -> 6e3191c1455468b3fc35a417fb565c1c5071aee1b7e7f85e30cf48a98d37d8b5-googletest-1.18.0.tar.gz
	https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/3.1.3/libjpeg-turbo-3.1.3.tar.gz -> 075920b826834ac4ddf97661cc73491047855859affd671d52079c6867c1c6c0-libjpeg-turbo-3.1.3.tar.gz
	https://github.com/pnggroup/libpng/archive/refs/tags/v1.6.58.tar.gz -> a9d4df463d36a6e5f9c29bd6f4967312d17e996c1854f3511f833924eb1993cf-v1.6.58.tar.gz
	https://github.com/madler/zlib/releases/download/v1.3.2/zlib-1.3.2.tar.gz -> bb329a0a2cd0274d05519d61c667c062e06990d72e125ee2dfa8de64f0119d16-zlib-1.3.2.tar.gz
	https://github.com/facebook/zstd/releases/download/v1.5.7/zstd-1.5.7.tar.gz -> eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3-zstd-1.5.7.tar.gz
	https://github.com/catchorg/Catch2/archive/refs/tags/v3.13.0.tar.gz -> 650795f6501af514f806e78c554729847b98db6935e69076f36bb03ed2e985ef-v3.13.0.tar.gz
	https://github.com/ianlancetaylor/libbacktrace/archive/793921876c981ce49759114d7bb89bb89b2d3a2d.tar.gz -> 858b1225351052234f7e71f0f36622fc9ad33aac947db7816d0b443ae0dd33ce-793921876c981ce49759114d7bb89bb89b2d3a2d.tar.gz
	https://github.com/mackron/miniaudio/archive/refs/tags/0.11.26.tar.gz -> 838ba55a21c9142adf7b76bdc4351e5cd8b7ae128f46b25ec25f94ae9969c600-0.11.26.tar.gz
	https://github.com/arthenica/giflib/archive/refs/tags/5.2.1.tar.gz -> b606fd11f489ecf343cbd3d810f47f99f51754b2c09de4904253ffb235e3df4a-5.2.1.tar.gz
	https://github.com/webmproject/libwebp/archive/refs/tags/v1.6.0.tar.gz -> 93a852c2b3efafee3723efd4636de855b46f9fe1efddd607e1f42f60fc8f2136-v1.6.0.tar.gz
	https://github.com/wolfpld/tracy/archive/refs/tags/v0.14.1.tar.gz -> bf4af567e9c7524d07f3caa745fad02fb33bd5694f11910750382d1efbb251c1-v0.14.1.tar.gz
	https://github.com/benvanik/cplusplus/archive/f7148eebbb18079babd42decb1cd9936b0370b2d.tar.gz -> cbde54d09095806149b18a0af4ebd54ac52b8e4dbc500aa858f056025bca458a-f7148eebbb18079babd42decb1cd9936b0370b2d.tar.gz
	https://github.com/microsoft/mimalloc/archive/refs/tags/v3.5.3.tar.gz -> 3b4a15153a59905995f7070296ed604bb5ccc00cabb8b93446931aff77224d47-v3.5.3.tar.gz
	https://github.com/iree-org/rdma-core-headers/archive/2d587c653b5b4b48ad1df0d74f0a6bac18c1c9b7.tar.gz -> 42aaf7129fab9fee0bdd1e94fe74d3b75038055d86e164d8c153f9091cd5ab90-2d587c653b5b4b48ad1df0d74f0a6bac18c1c9b7.tar.gz
	https://gitlab.freedesktop.org/mesa/libdrm/-/archive/33fab8cbca7f7581e955a675597d14412702edc4/libdrm-33fab8cbca7f7581e955a675597d14412702edc4.tar.bz2 -> 86732374758d8aabf64e92c9a34ab0dbf2b363c1860b3bdf98f7aad79193de90-libdrm-33fab8cbca7f7581e955a675597d14412702edc4.tar.bz2
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/udmabuf.h -> a3c84394744eb25490cd3884bfe95e7c0837a79b3ac313516603646cf04612f5-udmabuf.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/kfd_ioctl.h -> db48398039c14702df2b51b2461d80d36f7160479d45700b7e826051b1d2a997-kfd_ioctl.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/kfd_sysfs.h -> 1f26e1ea4a679b80605a4da221bc55e9f570f94f8eeccc53fb826dd0a7dedb00-kfd_sysfs.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/const.h -> 806c87c44e0a1a267b996c669ef36faeec94fee46bc4513f0d332d2169718855-const.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/stddef.h -> 3703ea363b0f4d3b75a3a1f59b7daaa0b81f2e18cc459fedd6b1df331e8662b8-stddef.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/io_uring.h -> 8488b223988fe798a9c1c81d13a550a27cac1f096bdd016ef9eb5e51adaf46a7-io_uring.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/io_uring/zcrx.h -> 820d8642160740bff5ba1d8d12d5d0464d0e3a765a7e454b901d134bf4b94ec0-zcrx.h
	https://raw.githubusercontent.com/torvalds/linux/a90ee4305c4a5df72c11b31dacfdc76e00fcf78a/include/uapi/linux/stat.h -> c900a05e031d999074db5ac3567f651ce2cf2f9f9e0a686810d6453c9f8b9526-stat.h
	https://raw.githubusercontent.com/amd/xdna-driver/025503bab93a2f347c07a878cf066c05d7662ae0/include/uapi/drm/amdxdna_accel.h -> 30bb4087cfc051c9175de135c16e8c3af7d867e9789b803727369fcc7ef18765-amdxdna_accel.h
	https://github.com/microsoft/DirectX-Headers/archive/6064ae312901a77e8700e84a2341470d050fcbca.tar.gz -> 65419b6c8af46d2a8d7db65769cb6bc3c60e02dc0cf9d6f25b437d825778cceb-6064ae312901a77e8700e84a2341470d050fcbca.tar.gz
	https://github.com/microsoft/libdxg/archive/5c28ebb4ead460c23ec5e87decb7d1af7285bb59.tar.gz -> f7223bd894c58ed72d36fe606ea45655f5a80e5062e6defc47f09ecfa87d89a5-5c28ebb4ead460c23ec5e87decb7d1af7285bb59.tar.gz
	https://github.com/KhronosGroup/SPIRV-Headers/archive/refs/tags/vulkan-sdk-1.4.357.0.tar.gz -> 4d703067a7e06331ccb37bdfed3f9b7879cc61969a2689ae95c95db34a47ff07-vulkan-sdk-1.4.357.0.tar.gz
	https://github.com/KhronosGroup/SPIRV-Tools/archive/refs/tags/vulkan-sdk-1.4.357.0.tar.gz -> d31e7109b6ef3559067e53e520870eafed7c9534d00db9728814b6df03fa4a5e-vulkan-sdk-1.4.357.0.tar.gz
	https://github.com/KhronosGroup/Vulkan-Headers/archive/refs/tags/vulkan-sdk-1.4.357.0.tar.gz -> e87dce08116151f6b6d7de6b6faf41498e87e6cf848ff16fa3bd5402190ad4a3-vulkan-sdk-1.4.357.0.tar.gz
	https://github.com/iree-org/hsa-runtime-headers/archive/4285513114a70f7cf4830c89279c8cfa57b901bb.tar.gz -> a906b35e77b9cee074995d144cf7718a0069eba08ba7bc741ee7576950fde923-4285513114a70f7cf4830c89279c8cfa57b901bb.tar.gz
	https://gpuopen.com/download/AMD_GPU_MR_ISA_XML_2026_03_05.zip -> 1f17587abc9d0d355cf6f65bdba7496838b4e8313922769199689615c434965c-AMD_GPU_MR_ISA_XML_2026_03_05.zip
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/loom_text_embed.c -> ${PN}-loom_text_embed.c
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/loom_text_embed.h -> ${PN}-loom_text_embed.h
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/loom_text_embed.cmake -> ${PN}-loom_text_embed.cmake
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/exports.map -> ${PN}-exports.map
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/exports.def -> ${PN}-exports.def
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/loom_image_wait.h -> ${PN}-loom_image_wait.h
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/embed/CMakeLists.txt -> ${PN}-CMakeLists.txt
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/upstream/loom_upstream.cmake -> ${PN}-loom_upstream.cmake
	https://raw.githubusercontent.com/gufo-org/gufo/v0.45.0/src/models/loom/upstream/export_upstream.py -> ${PN}-export_upstream.py
"

LICENSE="Apache-2.0-with-LLVM-exceptions MIT"
SLOT="0"
KEYWORDS="amd64"

AMDGPU_TARGETS=(
	gfx90a gfx940 gfx941 gfx942 gfx950
	gfx1100 gfx1101 gfx1102 gfx1103
	gfx1150 gfx1151 gfx1152 gfx1153
	gfx1200 gfx1201
)
IUSE="${AMDGPU_TARGETS[*]/#/+amdgpu_targets_}"
REQUIRED_USE="|| ( ${AMDGPU_TARGETS[*]/#/amdgpu_targets_} )"

S="${WORKDIR}/hrx-system-${_HRX_REV}"
BUILD_DIR="${WORKDIR}/build"

BDEPEND="
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}=
	')
	>=dev-build/cmake-3.26
	app-alternatives/ninja
	dev-vcs/git
	virtual/pkgconfig
	${PYTHON_DEPS}
"

pkg_setup() {
	llvm-r2_pkg_setup
	python-any-r1_pkg_setup
}

src_unpack() {
	unpack "${P}.tar.gz"

	mkdir -p "${WORKDIR}/embed/upstream" || die
	local file
	for file in \
		loom_text_embed.c loom_text_embed.h loom_text_embed.cmake \
		exports.map exports.def loom_image_wait.h CMakeLists.txt
	do
		cp "${DISTDIR}/${PN}-${file}" "${WORKDIR}/embed/${file}" || die
	done
	cp "${DISTDIR}/${PN}-loom_upstream.cmake" \
		"${WORKDIR}/embed/upstream/loom_upstream.cmake" || die
	cp "${DISTDIR}/${PN}-export_upstream.py" \
		"${WORKDIR}/embed/upstream/export_upstream.py" || die
}
src_prepare() {
	"${PYTHON}" "${FILESDIR}/hrx-deps.py" rewrite "${S}" "${DISTDIR}" || die
	cmake_src_prepare
}

src_configure() {
	local llvm_prefix
	llvm_prefix=$(get_llvm_prefix) || die
	export CC="${llvm_prefix}/bin/clang"
	export CXX="${llvm_prefix}/bin/clang++"

	local target targets=()
	for target in "${AMDGPU_TARGETS[@]}"; do
		use "amdgpu_targets_${target}" && targets+=( "${target}" )
	done
	((${#targets[@]})) || die "No AMDGPU target selected"

	local saved_ifs=${IFS}
	local IFS=\;
	local amdgpu_targets="${targets[*]}"
	local IFS=${saved_ifs}

	local mycmakeargs=(
		-DPython3_EXECUTABLE="${PYTHON}"
		-DBUILD_SHARED_LIBS=OFF
		-DCMAKE_POSITION_INDEPENDENT_CODE=ON
		-DIREE_ENABLE_POSITION_INDEPENDENT_CODE=ON
		-DIREE_BUILD_TESTS=OFF
		-DIREE_ENABLE_WERROR_FLAG=OFF
		-DLIBHRX_BUILD=OFF
		-DLOOM_BUILD=ON
		-DLOOM_IMPORT_CXX=ON
		-DIREE_CMAKE_TRY_FILE="${WORKDIR}/embed/upstream/loom_upstream.cmake"
		-DIREE_HAL_DRIVER_TASK=ON
		-DIREE_HAL_DRIVER_AMD_GPU=ON
		-DIREE_HAL_DRIVER_AMD_XDNA=OFF
		-DAMDF_FAMILY_XDNA=OFF
		-DIREE_ENABLE_VULKAN=OFF
		-DIREE_HAL_DRIVER_VULKAN=OFF
		-DIREE_HAL_DRIVER_WEBGPU=OFF
		-DIREE_ENABLE_D3D12=OFF
		-DLOOM_SERVE_IMAGE_INPUT=OFF
		-DLOOM_SERVE_AUDIO_CODECS=
		-DLOOM_TARGET_DEFAULT=OFF
		-DLOOM_TARGET_ALL_CPU=ON
		-DLOOM_TARGET_ALL_AMD_GPU=ON
		-DLOOM_ARCH_AMDGPU_TARGETS="${amdgpu_targets}"
	)

	CMAKE_BUILD_TYPE=Release
	cmake_src_configure
}

src_compile() {
	cmake --build "${BUILD_DIR}" --target loom_upstream -- -d keeprsp || die
	"${PYTHON}" "${WORKDIR}/embed/upstream/export_upstream.py" \
		"${S}" "${BUILD_DIR}" "${WORKDIR}/upstream" "${_HRX_REV}" || die

	local llvm_prefix
	llvm_prefix=$(get_llvm_prefix) || die
	cmake -S "${WORKDIR}/embed" -B "${WORKDIR}/embed-build" -G Ninja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_C_COMPILER="${llvm_prefix}/bin/clang" \
		-DCMAKE_CXX_COMPILER="${llvm_prefix}/bin/clang++" \
		-DLOOM_UPSTREAM="${WORKDIR}/upstream" || die
	cmake --build "${WORKDIR}/embed-build" --target loom_text_embed || die
}
src_install() {
	local libdir="usr/$(get_libdir)"

	exeinto "/${libdir}"
	doexe "${WORKDIR}/embed-build/libloom_text_embed.so"

	insinto /usr/include
	doins "${WORKDIR}/embed/loom_text_embed.h"

	insinto "/usr/share/licenses/loom-runtime"
	doins "${S}/LICENSE"
	doins "${FILESDIR}/LICENSE.gufo"

	cat > "${T}/loom-text-embed.pc" <<EOF_PC || die
prefix=${EPREFIX}/usr
libdir=\${prefix}/$(get_libdir)
includedir=\${prefix}/include
Name: loom-text-embed
Description: Loom text model embedding runtime
Version: ${PV}
Libs: -L\${libdir} -lloom_text_embed
Cflags: -I\${includedir}
EOF_PC

	insinto "/${libdir}/pkgconfig"
	doins "${T}/loom-text-embed.pc"
}
