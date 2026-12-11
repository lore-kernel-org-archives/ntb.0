Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006465;
	b=MCy6l6VT//0vJO4BvKyMW35l+ucrFxRco+44YRTSNTz2+WdxVljuizu1exwKosU49Bvw
	 xd2Bunjans31cHstWtkrYOI/+j/ASDpQ90sITAyw00FNHlq+ZcCQWDAYNlTh/oYRHjtXg
	 S7QX62AEMEyq3eFPenIPpRAy5hB3qTFVztyuErNONVxiVSeGsbis3qGLDpKBMCcAPYH8z
	 iym92c/k4b6awQmhZskLQF7YmYtZpwnWSGKQINsfHMD1vtkW1mXxcGAq3jJoh1fXsAb9M
	 h+cJCBoRpQjwW2bYHwS3iukcFk5Um1uf7YdY47ZoBqjXZ1U907k1FXoyS21WCb19MEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fQutiI53fzDzWLOYYZ0NLdcf4R+mWKhC/UijnlYawjs=;
	b=4Ar0IGujdjfoatC6UjMm3iXySA6upzXyd98JyxPcpn1BfL9TfpQLUJ7cPM561INXENa6
	 uvUoGpLbqkx3+wbn5WBIR+XfFocqfEpMHyN9AQAM1J2gSUbql24Mmzvf9GRxo2OI/s48i
	 WKKhLbBOWMtWt/6BbeW0IRTyAjalRQ4J8axGQHs0ey09gCaqc2YngkPJAJgk+1M9KcUOn
	 H6m4+Q+d0VEre3Ny4JCQFwqWelGcbOr+f8RlLduMMMus+pqz7uKzCvMTei/O1B+bWBoVw
	 NfQVa0oikUVajCrOKEZpOFr6hGk7ls9Jw5rJHDjA2B5XcZ7WfopAXrwfwEY6SHdpmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llhhAjme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A061606A31A;
	Fri, 11 Dec 2026 16:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llhhAjme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2861F01563;
	Fri, 11 Dec 2026 16:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006465;
	bh=fQutiI53fzDzWLOYYZ0NLdcf4R+mWKhC/UijnlYawjs=;
	h=From:To:Cc:Subject:Date;
	b=llhhAjmebl7xgcG1J4NYXFrshsmKEVBaX2Llr395/2iONIVDkm4JSSiKRPsYqO5+K
	 9oZJJDYrq/Xid4dacqmwRUl9zW594hyrF+rs5cGOUe7DhrdSJPqSFS9Dgh2jWk0wO3
	 mRM4A0uBqi0bc7bQH59E/cVvOFtqQTKfZKrT9i8WsfYwMBuwzoQWjal2rWhpZn+hkn
	 KGEb/sf3zyMZfiQgqcOCc9neu4MBg8yTQv9mravp5JQYcjxq883CUp27qYpuuoAAyI
	 gTs/zbud+CiAZn371DiJ+pF0Y/ShfNkYwR51ID63k+pi/pK2vU5JW17FVPpYyfAQk1
	 dOvDu/NZ2//tQ==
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
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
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
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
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
	Peter Geis <pgwipeout@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simon Xue <xxm@rock-chips.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and bounds issues
Date: Fri, 11 Dec 2026 16:26:09 +0000
Message-ID: <20261211162734.32596-1-lee@kernel.org>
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

This series fixes twelve endpoint NTB/vNTB, chained-IRQ and domain
teardown, MSI-X SRCU ordering, and bounds bugs across PCI core and
controller drivers.

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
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
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Honghui Zhang <honghui.zhang@mediatek.com>
Cc: imx@lists.linux.dev
Cc: Jake Oshins <jakeo@microsoft.com>
Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>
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
Cc: linux-rockchip@lists.infradead.org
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
Cc: Peter Geis <pgwipeout@gmail.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Simon Xue <xxm@rock-chips.com>
Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (12):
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
  PCI: rockchip-dwc: Tear down INTx handler and IRQ domain on host init
    failure
  PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
  PCI: mediatek: Tear down port IRQs and domains on probe failure
  PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 .../pci/controller/dwc/pcie-designware-host.c | 13 +++++-
 drivers/pci/controller/dwc/pcie-dw-rockchip.c |  4 ++
 drivers/pci/controller/pci-hyperv.c           | 23 ++++++----
 drivers/pci/controller/pcie-apple.c           | 13 +++++-
 drivers/pci/controller/pcie-mediatek.c        | 41 ++++++++++++------
 drivers/pci/controller/vmd.c                  | 20 +++++++--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 23 +++++++++-
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 43 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 10 files changed, 140 insertions(+), 51 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

