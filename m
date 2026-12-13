Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179197;
	b=NrmGvBwgtcmluqa+iW6VANP3K7WnEgAUas7XhA0hsNF2WkBe57u0ptHmjPi57W+hHieb
	 LIrY/8I5Q+a4d+nv+b7dDOkUUygyOXVNhaNrfxdNAkOzR2GlwZGHt+ewrXCG3GTRGKTXu
	 uV2QGBOJ+bvAIicEeYm+M5D3WzE478abMJZOAWtxcyiu3z/DnjPZgYvhd7qUc29mWICwt
	 xOUntIVO8YztgUblpBVfd/s6pwIRpXhfwGV3QyjYVW8tmp1vbTwzCGxyiskO7WM4nwtul
	 JCcyu4xteQaFhvLbZQiQFuw+YA+wHNv9zwRZkkyDqPeRKR7HH5X0Y75uva7nmCjS+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pu9kcNlQ55o5/8brccg7+yaa5yfXnrwNO4BlEbjdvo8=;
	b=R2lhT59VyRCTDePkq6+AIVE+3alezVopVFrCrT1ApCjKL4bp/ovVUfLLYSYZFg4kueLF
	 z5LVRzI1o4xJHHXi6LFToUewFQtCm7rVpqZDfBHC4QOU1A1/T+KuYnCbhZz8d63rnPUmY
	 ESluJDUPBEmWVn+/z7c6YCYtla3oLD+eyNQsQkPlNcqZ31RbXJrTjvQeOxomOLy/9iidN
	 OATVT1cjX4slmJd4DubSiOVCLYVlbsRQgeHzg1adpznBxdaYY2DFV0wlXSAwjb36NgR6P
	 OhrCgaeKJf5BQVGld6QKhMHEmkLPhJPcPLaoRhL+XtG7TOBZSFaAcgT7UBVUIW3m0gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC249606A327;
	Sun, 13 Dec 2026 16:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF5A1F01562;
	Sun, 13 Dec 2026 16:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179197;
	bh=Pu9kcNlQ55o5/8brccg7+yaa5yfXnrwNO4BlEbjdvo8=;
	h=From:To:Cc:Subject:Date;
	b=Bg7OX+ZjSVswHEbGWjiWN2qrnXmQjtifNCAvktWCditz7KYN5VvdhtY5vXE9KHN3g
	 ZWOyg5BTTulRGIeSKSehlmW2M11QB7kxL2gA032ekEMFfMVkaezgHbd29QyeyBdGuQ
	 39kw/xxnKyGEXSqxFalZLU0UDFxZxRnuOg29VxKQ6dKWzS3MmDb1/TMDn1hK8EzH68
	 gpfAP/ujXpKyqrfMaxjB7/Nq30WiFN+QVeiljr+PborEBKxHv7jEnU3r5dxV3VjAyZ
	 H19ZLQiMMGf+Q/ldKbzGURz0UzIF/YnFDx2rYtjf/wEYMrnnn0IruFEzgVRAPrr5hg
	 iaXvADeKywrUQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Allen Hubbe <allenbh@gmail.com>,
	Alyssa Rosenzweig <alyssa@rosenzweig.io>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dexuan Cui <decui@microsoft.com>,
	Frank Li <Frank.Li@kernel.org>,
	Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	imx@lists.linux.dev,
	Jake Oshins <jakeo@microsoft.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Jon Derrick <jonathan.derrick@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Keith Busch <kbusch@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v2 00/11] PCI: Fix IRQ domain, endpoint lifecycle, overflow, and teardown bugs
Date: Sun, 13 Dec 2026 16:24:56 +0000
Message-ID: <20261213162627.3282537-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series addresses eleven Critical and High severity reports across
PCI core, host controller, and endpoint function drivers, rebased onto
linux-next.  The fixes cover scratchpad bounds and BAR allocation
overflow in pci-epf-vntb, cmd_handler ordering and unbind guards in
pci-epf-ntb, hwirq teardown in pci-hyperv, unsigned index checks in
PCI/TPH, OF phandle parsing in layerscape, MSI chained handler
synchronisation in pcie-designware-host, MSI parent IRQ domain error
unwind in pcie-apple, port IRQ teardown in pcie-mediatek, and MSI-X/SRCU
teardown order in vmd.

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
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Alyssa Rosenzweig <alyssa@rosenzweig.io>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gustavo Pimentel <gustavo.pimentel@synopsys.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Honghui Zhang <honghui.zhang@mediatek.com>
Cc: imx@lists.linux.dev
Cc: Jake Oshins <jakeo@microsoft.com>
Cc: Jingoo Han <jingoohan1@gmail.com>
Cc: Jon Derrick <jonathan.derrick@intel.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-hyperv@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Kettenis <kettenis@openbsd.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Michael Kelley <mhklinux@outlook.com>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
Cc: ntb@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>
Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (11):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad
    BAR allocation
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or
    duplicate unbinds
  PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on
    error
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot
  PCI: dwc: Synchronise in-flight MSI handlers after clearing chained
    handlers
  PCI: apple: Remove MSI parent IRQ domain on probe failure
  PCI: mediatek: Tear down port IRQs and domains on probe failure
  PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 .../pci/controller/dwc/pcie-designware-host.c | 13 +++++-
 drivers/pci/controller/pci-hyperv.c           | 23 ++++++----
 drivers/pci/controller/pcie-apple.c           | 11 ++++-
 drivers/pci/controller/pcie-mediatek.c        | 41 ++++++++++++------
 drivers/pci/controller/vmd.c                  | 20 +++++++--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 28 +++++++++---
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 43 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 9 files changed, 136 insertions(+), 54 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

