Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179206;
	b=xRQT7oab7fhaFtZDbTx2Dygb9xgv/NcaCot7FcjyaY3Tk0LDBT+4CWA+VWnHxg4lGh0w
	 VSR2CnsANqtwON1TJOBybLdusOGEYb4JyOPN7P4MxCWBEF4tcqzq4k+tYvtkPpNTlMP4Q
	 YFAsPqNeZ8j6iFXKcn7ZagKglD506//pfCdMF6OntSemddGUneMYWz/QoDg4+3e6BrnBd
	 ORwN009Ry36Cd8jWb+qyAtEfKSlpnFx1Su/aacI8OA5f4V/pzyjsfmTsEC6tfmrL66Q98
	 OJHYDZiO7TBPKwmWFNrfuFmfYREwEXPJlL+/v2ZF+KO8xCvJSlFaAhX9TshorfTWU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NZQkE1JcGDbWBanYB1IcBtGRcSXIHdUM/eJ8Hbn6yGU=;
	b=aMw8ZvXflOZH1FaTD49SVix7bWmbP47NaGZSJX84Ag8LwIv0uSbAYDAA12y53v0H/99b
	 /UlqnUGWvDxai0i3clKo2ZXRB4prOJHNtBuI76o1OaFDxnoyXDm31R0xFyPe+l/ahUNQD
	 49Z3FTp0ndLWHOnOW20m9nCzUKdIbEUO3wgPxigbNIMPkzFaThwY7oiVt4b5i5DIpeE9m
	 fxLuB07o0GG9oTUfFX4/ENfeKeXrd5bbTkKvU9rY/IHZod9t2fKdRlft7zMebQuRBceOq
	 SZaA5ccQ/Kb2PfBd5AicvIV++L6fgsrD2D54QknR9F2z+msRshoqLJ9AjM2ln4mbj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STjiVLzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFE2606A31D;
	Sun, 13 Dec 2026 16:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STjiVLzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB531F01563;
	Sun, 13 Dec 2026 16:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179206;
	bh=NZQkE1JcGDbWBanYB1IcBtGRcSXIHdUM/eJ8Hbn6yGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=STjiVLzVfFC6ctu5mZdV4/Fh28OHAeuTppv5UQX034zNsumUUg5qOo6pex8khTiU5
	 iY4LhUk4ZeOJbWaK3tVmvKeu8vtM+gAc7YIdfXzawcQlZf5zG5hpaxGlIVeabDHQWe
	 TrJT6FNFaVb+rsrQ3wD7NtKfBEuSiyJPCwmOuf2EIvZJD5QM5YHDhPhNQdpFH6RaTs
	 DDC4k47Kx4kW+SlNDrNkSCXQxCF6BXt6GKHVnXqkqxKGuAIZkxNhDA5aURCTpJ0qun
	 c6hVfy1If5E0c8jN9HFGx/6vwOzxvJKmzeoLCHeEpT2o+lT84r/XbVgWbvdXSaKh4w
	 0b0yjFVLEdgFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Koichiro Den <den@valinux.co.jp>,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 01/11] PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and bounds-check scratchpad index
Date: Sun, 13 Dec 2026 16:24:57 +0000
Message-ID: <20261213162627.3282537-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The vntb scratchpad accessors read spad_offset and spad_count back from
the host-writable BAR control structure ntb->reg and do not validate
idx against spad_count.  A malicious or buggy host can corrupt
spad_offset or spad_count to trigger out-of-bounds MMIO reads and
writes in the endpoint kernel.

Store spad_offset in kernel-private struct epf_ntb alongside
spad_count, read both values from ntb instead of ntb->reg, and validate
idx against ntb->spad_count.

Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
Closes: https://sashiko.dev/#/bug/linux-61194199-b0b2-45ef-945c-7fb07017d4d8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/endpoint/functions/pci-epf-vntb.c | 35 ++++++++++++-------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
index 1c34aae52fdb..5625a48b1a3a 100644
--- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
@@ -160,6 +160,7 @@ struct epf_ntb {
 	 */
 	bool msi_doorbell;
 	u32 spad_size;
+	u32 spad_offset;
 	u32 msix_table_offset;
 
 	enum pci_barno epf_ntb_bar[VNTB_BAR_NUM];
@@ -541,6 +542,7 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
 
 	ctrl = ntb->reg;
 	ctrl->spad_offset = ctrl_size;
+	ntb->spad_offset = ctrl_size;
 
 	ctrl->spad_count = spad_count;
 	ctrl->num_mws = ntb->num_mws;
@@ -1565,21 +1567,26 @@ static int vntb_epf_link_enable(struct ntb_dev *ntb,
 static u32 vntb_epf_spad_read(struct ntb_dev *ndev, int idx)
 {
 	struct epf_ntb *ntb = ntb_ndev(ndev);
-	int off = ntb->reg->spad_offset, ct = ntb->reg->spad_count * sizeof(u32);
-	u32 val;
+	u32 off = ntb->spad_offset;
+	size_t ct = (size_t)ntb->spad_count * sizeof(u32);
 	void __iomem *base = (void __iomem *)ntb->reg;
 
-	val = readl(base + off + ct + idx * sizeof(u32));
-	return val;
+	if (idx < 0 || idx >= ntb->spad_count)
+		return 0;
+
+	return readl(base + off + ct + idx * sizeof(u32));
 }
 
 static int vntb_epf_spad_write(struct ntb_dev *ndev, int idx, u32 val)
 {
 	struct epf_ntb *ntb = ntb_ndev(ndev);
-	struct epf_ntb_ctrl *ctrl = ntb->reg;
-	int off = ctrl->spad_offset, ct = ctrl->spad_count * sizeof(u32);
+	u32 off = ntb->spad_offset;
+	size_t ct = (size_t)ntb->spad_count * sizeof(u32);
 	void __iomem *base = (void __iomem *)ntb->reg;
 
+	if (idx < 0 || idx >= ntb->spad_count)
+		return -EINVAL;
+
 	writel(val, base + off + ct + idx * sizeof(u32));
 	return 0;
 }
@@ -1587,22 +1594,24 @@ static int vntb_epf_spad_write(struct ntb_dev *ndev, int idx, u32 val)
 static u32 vntb_epf_peer_spad_read(struct ntb_dev *ndev, int pidx, int idx)
 {
 	struct epf_ntb *ntb = ntb_ndev(ndev);
-	struct epf_ntb_ctrl *ctrl = ntb->reg;
-	int off = ctrl->spad_offset;
+	u32 off = ntb->spad_offset;
 	void __iomem *base = (void __iomem *)ntb->reg;
-	u32 val;
 
-	val = readl(base + off + idx * sizeof(u32));
-	return val;
+	if (idx < 0 || idx >= ntb->spad_count)
+		return 0;
+
+	return readl(base + off + idx * sizeof(u32));
 }
 
 static int vntb_epf_peer_spad_write(struct ntb_dev *ndev, int pidx, int idx, u32 val)
 {
 	struct epf_ntb *ntb = ntb_ndev(ndev);
-	struct epf_ntb_ctrl *ctrl = ntb->reg;
-	int off = ctrl->spad_offset;
+	u32 off = ntb->spad_offset;
 	void __iomem *base = (void __iomem *)ntb->reg;
 
+	if (idx < 0 || idx >= ntb->spad_count)
+		return -EINVAL;
+
 	writel(val, base + off + idx * sizeof(u32));
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

