EAPI=8

CARGO_OPTIONAL=1
# The Rust workspace pins rust-version = 1.89.
RUST_MIN_VER="1.89.0"

ROCM_VERSION=10.2.0
LLVM_COMPAT=( 23 )

# Registry crates for the Rust components (root-level Cargo.lock).
# Regenerate against Cargo.lock on every bump.
CRATES="
	addr2line@0.27.1
	adler2@2.0.1
	anstyle@1.0.14
	autocfg@1.5.1
	axum-core@0.5.6
	axum@0.8.9
	backtrace@0.3.77
	base64@0.22.1
	bitflags@2.13.2
	block-buffer@0.12.1
	bytemuck@1.25.2
	bytes@1.10.1
	cc@1.12.0
	cfg-if@1.0.5
	clap@4.5.61
	clap_builder@4.5.61
	clap_lex@1.1.2
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	cpufeatures@0.3.1
	crc32fast@1.5.3
	crypto-common@0.2.2
	digest@0.11.3
	extended@0.1.0
	fdeflate@0.3.7
	find-msvc-tools@0.1.16
	flate2@1.1.10
	fnv@1.0.7
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	getrandom@0.2.17
	gimli@0.34.0
	http-body-util@0.1.3
	http-body@1.1.0
	http@1.3.1
	httparse@1.10.1
	httpdate@1.0.3
	hybrid-array@0.4.15
	hyper-util@0.1.14
	hyper@1.6.0
	ipnet@2.12.3
	itoa@1.0.19
	lazy_static@1.5.1
	libc@0.2.191
	log@0.4.35
	matchit@0.8.4
	memchr@2.8.3
	mime@0.3.18
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	num-complex@0.4.6
	num-traits@0.2.19
	object@0.40.0
	once_cell@1.21.4
	openssl-probe@0.2.2
	percent-encoding@2.3.2
	pin-project-lite@0.2.18
	png@0.18.1
	proc-macro2@1.0.107
	quote@1.0.47
	regex-lite@0.1.9
	ring@0.17.14
	rustc-demangle@0.1.28
	rustls-native-certs@0.8.5
	rustls-pki-types@1.16.0
	rustls-webpki@0.103.17
	rustls@0.23.46
	ryu@1.0.23
	schannel@0.1.30
	security-framework-sys@2.17.0
	security-framework@3.7.0
	serde_core@1.0.228
	serde_derive@1.0.228
	sha2@0.11.1
	shlex@2.0.1
	simd-adler32@0.3.10
	slab@0.4.12
	smallvec@1.16.5
	socket2@0.5.10
	subtle@2.6.1
	symphonia-bundle-flac@0.6.1
	symphonia-bundle-mp3@0.6.1
	symphonia-codec-aac@0.6.1
	symphonia-codec-adpcm@0.6.1
	symphonia-codec-alac@0.6.1
	symphonia-codec-pcm@0.6.1
	symphonia-codec-vorbis@0.6.1
	symphonia-common@0.6.1
	symphonia-core@0.6.1
	symphonia-format-isomp4@0.6.1
	symphonia-format-mkv@0.6.1
	symphonia-format-ogg@0.6.1
	symphonia-format-riff@0.6.1
	symphonia-metadata@0.6.1
	symphonia@0.6.1
	syn@2.0.119
	sync_wrapper@1.0.3
	tokio-macros@2.5.0
	tokio-rustls@0.26.6
	tokio@1.45.1
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-core@0.1.36
	tracing@0.1.44
	try-lock@0.2.5
	typenum@1.20.1
	unicode-ident@1.0.24
	untrusted@0.9.0
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	windows-link@0.2.1
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	zeroize@1.9.2
	zlib-rs@0.6.8
	zune-core@0.5.3
	zune-jpeg@0.5.15
"

inherit cargo cmake flag-o-matic llvm-r2 rocm

DESCRIPTION="Local inference engine optimized for AMD Strix Halo (gfx1151)"
HOMEPAGE="https://github.com/gufo-org/gufo"

SRC_URI="
	https://github.com/gufo-org/gufo/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT BSD ISC Apache-2.0 MPL-2.0
	|| ( Apache-2.0 MIT )
	|| ( 0BSD Apache-2.0 MIT )
	|| ( Apache-2.0 MIT ZLIB )
	ZLIB
	Unicode-3.0
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="deepseek-v4-flash loom"

REQUIRED_USE="amdgpu_targets_gfx1151"

RDEPEND="
	dev-util/hip:0/10.2[hip,video_cards_amdgpu]

	sci-libs/hipBLAS:0/10.2[${ROCM_USEDEP}]
	sci-libs/hipBLASLt:0/10.2[${ROCM_USEDEP}]
	sci-libs/hipCUB:0/10.2[${ROCM_USEDEP}]
	sci-libs/rocBLAS:0/10.2[${ROCM_USEDEP}]
	sci-libs/rocPRIM:0/10.2[${ROCM_USEDEP}]
	deepseek-v4-flash? ( sci-libs/rocWMMA:0/10.2[${ROCM_USEDEP}] )

	dev-util/xrt

	loom? ( sci-ml/loom-text-embed:0[amdgpu_targets_gfx1151] )
	dev-libs/icu
	dev-libs/openssl
	media-libs/libwebp
	media-libs/opus
	media-video/ffmpeg
"

DEPEND="
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}=
	')

	${RDEPEND}
"

BDEPEND="
	dev-build/cmake
	app-alternatives/ninja
	virtual/pkgconfig
	dev-util/hipcc:0/10.2
	${RUST_DEPEND}
"

PATCHES=(
	"${FILESDIR}"/${PN}-0.41.0-rocwmma-probe.patch
	"${FILESDIR}"/${P}-clang-23-bf16.patch
	"${FILESDIR}"/${P}-loom-external-runtime.patch
)

src_unpack() {
	unpack ${P}.tar.gz

	cargo_crate_unpack
	cargo_gen_config
}

src_configure() {
	if use loom; then
		pkg-config --exists loom-text-embed || \
			die "loom support requires sci-ml/loom-text-embed"
	fi
	local llvm_prefix
	llvm_prefix=$(get_llvm_prefix) || die

	local clang="${llvm_prefix}/bin/clang"
	# Export CC/CXX because the cargo build driven by ninja later runs
	# cc-rs to compile bundled C code, and it builds with whatever CC
	# points at. Those units must not come from GCC: its LTO objects are
	# not understood by the final clang/lld link. cmake gets the same
	# compilers explicitly below.
	export CC="${clang}"
	export CXX="${clang}++"

	local hipclangpath
	hipclangpath=$(hipconfig --hipclangpath) || die

	local hipclang="${hipclangpath}/${CHOST}-clang"
	[[ -x ${hipclang} ]] || die "HIP Clang not found: ${hipclang}"

	append-cflags -DNDEBUG
	append-cxxflags -DNDEBUG

	export ROCM_PATH="${EPREFIX}/usr"
	export HIP_PATH="${EPREFIX}/usr"

	# Loom uses the system loom-text-embed runtime.
	local -a gufo_ext=(
		embedding_gemma2
		inkling2
		minimax_h3
		nemochonk_nano
		qwen
		qwen3_asr
		qwen3_reranker
		qwen3_tts
		qwen38_flash_next
		qwen4_35b_a3b
		qwen_image_21
		yue2
	)

	use deepseek-v4-flash && gufo_ext+=( deepseek41flash )
	use loom && gufo_ext+=( loom )

	local IFS=\;
	local gufo_extensions="${gufo_ext[*]}"

	local mycmakeargs=(
		-DCMAKE_SKIP_RPATH=ON

		-DCMAKE_C_COMPILER="${clang}"
		-DCMAKE_CXX_COMPILER="${clang}++"

		-DCMAKE_HIP_COMPILER="${hipclang}"
		-DCMAKE_HIP_COMPILER_ROCM_ROOT="${EPREFIX}/usr"
		-DCMAKE_HIP_ARCHITECTURES=gfx1151

		-DENGINE_ENABLE_HIP=ON
		-DBUILD_TESTING=OFF
		-DGUFO_BUILD_TOOLS=OFF

		-DGUFO_EXTENSIONS="${gufo_extensions}"
		-DGUFO_RELEASE_VERSION="${PV}"
		-DGUFO_REVISION="${PV}"

		-DGUFO_FFMPEG_EXECUTABLE="${EPREFIX}/usr/bin/ffmpeg"
		-DGUFO_FFPROBE_EXECUTABLE="${EPREFIX}/usr/bin/ffprobe"
	)

	cmake_src_configure
}

src_test() {
	[[ -c /dev/kfd ]] && check_amdgpu
	"${BUILD_DIR}/gufo" --version || die
	"${BUILD_DIR}/gufo" --help >/dev/null || die
}
