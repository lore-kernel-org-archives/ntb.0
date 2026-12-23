Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027866;
	b=G46bpW+lrbnQdKtMg3ylNFUwryiwOPrYhOiDuwKmCDE4esl+hOcHsCd3w51ftsc/nmL0
	 r4Wwu2xl6BOhsbW7j9I3ejB3z03nxoTqG2Xp09T9LAPyIHrW4km7t/dL+mii776EKy1NO
	 mUplBAP9gdT5BaMqCQmcTtILVaA0Ey+HoXm1rBORFQ9xdS4XQc2nZzWY2zHwwsPNgPSVu
	 niGYPaIwg/MX9+/6pnX7EouFcVtl5Q/NoMYBAj1x+atE/oIIZzTZyWygTj9jhJWLShG1K
	 g4D893XTOq0P836F7agcgzcU7s4eTwdPVammV0u3Lbcjqb6sHFNjii3QrSH32UsMI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	b=qNoZExJqMzINeqtUoCeAU1Oe4eHw6sDfuOFveqPEBSruC0kEnBq5zWTR1nRCr8PY16QH
	 liFBRHi+K41uTE282r4q0GAHUnfw0tlaFZRx1EBjsBOAG4ntwuoJogsyyHMqfn2ubrW3A
	 0Jqdz8o0ypGVZMeFXE2/VRrhj02zoA/b5TSKfIhnTXYPikmzcZt0LgX44gnWiAq2pJhfj
	 yZgL3cz74L1kBUfXynAB24Ag0+sP+NU3mdhCFOZ5+7UAkQXYYDCIUAtqeifSmAFk4GB07
	 8cDF2ntlBM3SjT16Jw9v5fpQw0o9/U/AyfMzUvZiFvl6cHk2VONTdjbjTwZhbhrL+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fg/Oq0J0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECDD606A31A;
	Wed, 23 Dec 2026 12:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571631F000DA;
	Wed, 23 Dec 2026 12:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027865;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	h=From:To:Cc:Subject:Date;
	b=Fg/Oq0J0zm978G0g3sCvhM7xbP6aYeCVtL+Qg0QRZuBygdWB7ip46dcTfVcsMqqEj
	 CDpms+6xVOQ2nOHhavkVYKKXLZ/6brYs6LmZr9BDMVuJl7zA4PC84ty+ru58uFEtgu
	 t+Wu+mHfOKhT6fznPQaPFqLIMaHgpxV5SuwmTEYxTARG9x4aUKuQVJ7sLi2tZgSLPH
	 OiewXoTKWy3JJx8ryoO/V0nKNbY/Or3J4Yoe9cjgEA5Ir+oE0/VkH+HEaYmsNvfyz4
	 qcKmEVYmVKtoRvAVnuv3n+wrn6KH3wR/L05asbBbXGn1Jvl4PoZ04KhQmZNRggvjiJ
	 4280SkCOKJVSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Jon Mason <jdmason@kudzu.us>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v3 0/4] PCI: Fix endpoint lifecycle, scratchpad bounds, TPH, and layerscape bugs
Date: Wed, 23 Dec 2026 12:10:15 +0000
Message-ID: <20261223121058.1406652-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series resolves the four remaining issues across PCI endpoint NTB
drivers, PCI/TPH, and PCI/layerscape after the other seven patches from
v2 were applied.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop the seven patches already applied from v2 (pci-epf-vntb
   pci_epf_alloc_space(), pci-epf-ntb memory window overflow, PCI: hv,
   PCI: armada8k, PCI: apple, PCI: mobiveil, and PCI: brcmstb)
 - pci-epf-vntb (patch 1): also cache immutable reg_spad_count in
   struct epf_ntb alongside spad_offset to avoid racing with concurrent
   configfs writes to ntb->spad_count
 - PCI: layerscape (patch 4): collect Reviewed-by tag from Frank Li

v1 => v2:
 - Rebase onto latest linux-next
 - Drop pcie-dw-rockchip patch (already fixed upstream in commit
   cc744aa829fa ("PCI: rockchip-dw: Fix potential stale INTx handler on
   probe failure"))
 - pci-epf-ntb (patch 3): remove redundant cancel_delayed_work_sync() in
   epf_ntb_epc_cleanup_interface() and update stale kernel-doc on
   epf_ntb_epc_init_interface()
 - PCI: hv (patch 5): fold Reviewed-by and Tested-by from Michael Kelley
 - pcie-apple (patch 9): store msi_domain in struct apple_pcie and call
   irq_domain_remove() explicitly only on pci_host_common_init() failure
   rather than via devm, keeping older Stable trees safe from unload UAF

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: ntb@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (4):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 15 ++++---
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 39 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 4 files changed, 42 insertions(+), 23 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

