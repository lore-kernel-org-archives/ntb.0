Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027877;
	b=btrfvVS9Ooh+4is2mlI28zrOBKdoRYReAajiyR9/Q+Cd8Azu91qabuINgz4oVEYHeNHT
	 LkAJKNmozIiGJulatgea3S3zDulcdevSQ8gsKE23PTtGunV96w9YnOJie/5iF6hNx+fwM
	 bbwUGe0XwKYwDn2r8qxMiSbbL+Z7428h4Eeb8dDaW0TidzPI8AAie5ZNY3U/m06seqAP6
	 L0nE5p1phLG89WvKHps6/N1Wc7Xs1nubar+fgwrK1FdneA8dPriAfghz6cs4le9E1JT7V
	 h1/0niZoar9mcQ+mdKw5hE6SMW2DxC+Gq1pOQ5v52D46usfPk2Cvg4bJIMsqeBZL7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SpDnoAmgaKKQUMOykNUU/CoKr2WIpWqwWwOzwWKz3uI=;
	b=hfOC28WRAtpGWO/7iD3V92vTgNgOOzAXPmUva8B1Hax89albTGMaNeHMRLcA//IqVxqV
	 dbYxt81FGMYkuLnjBM40IGnu7kCRY6/zEx0JzOFHbWvJ8HKXoHx8MsX/k7sZ/2dFksfLw
	 HPG8FNdjyZSvn5GIf+rt/H7T+BfZGAAVSECMNRRmZTYp/4D2CaeYJEQ+DONOi1qUI2ihZ
	 92xvBCXqNVbIIrxJKhXhHjlCYgljWh8+YMvrsfSduZ6KDU58IdYpqmdZDDQjL0YAoNYO1
	 LPCQHGrijBAm4UoXDBXxzR9vH8wa1vz1miL9ZqfBfLBCM4LwZTYxUn4JNlngjZWuwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPnGwFkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4F1606A31A;
	Wed, 23 Dec 2026 12:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPnGwFkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D78A1F000DA;
	Wed, 23 Dec 2026 12:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027877;
	bh=SpDnoAmgaKKQUMOykNUU/CoKr2WIpWqwWwOzwWKz3uI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PPnGwFkTKnez7X8qxfJA4axTQADiFxHbboH8ohlzcYGPEe7VaGlD02qTiejSi1w6u
	 p9WxXxmoNGytB0FuS5shJCG1UYY+rxk1dXoHfEQluMWqZ4K7iKhgAcF2Sa4XB9GlAS
	 wzK8pyBlnrJioNmb9s8YDmJt23AQrxyY5CQ9GE0vmHuPXQ3fKSID5yZQH1DnG1Q4qj
	 h5YUedlqu/8VyBs1+brzOGun+R4qx/VA7avl/w+T1q9WaJCa12nQaIWIWJb1+GQLWR
	 nWejdcbnrAxerFxGAJwxmE74QfIFFrDum8VycQWp+SB+AzG7Hq1UVf9T6islYRSNIK
	 LrF24EVZOoLuA==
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
Subject: [PATCH v3 1/4] PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and bounds-check scratchpad index
Date: Wed, 23 Dec 2026 12:10:16 +0000
Message-ID: <20261223121058.1406652-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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
writes in the endpoint kernel.  Reading the configfs-backed
ntb->spad_count directly can also race with concurrent configfs writes
during bind.

Cache the allocated spad_offset and reg_spad_count in kernel-private
struct epf_ntb when epf_ntb_config_spad_bar_alloc() allocates the BAR,
read both immutable values from ntb instead of ntb->reg, and validate
idx against ntb->reg_spad_count.

Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
Closes: https://sashiko.dev/#/bug/linux-61194199-b0b2-45ef-945c-7fb07017d4d8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Cache immutable reg_spad_count in struct epf_ntb alongside
   spad_offset during BAR allocation and validate against it in all
   four scratchpad accessors instead of reading configfs-backed
   ntb->spad_count
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/endpoint/functions/pci-epf-vntb.c | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
index 42a3e106c653..273e32bf5ad3 100644
--- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
@@ -160,6 +160,8 @@ struct epf_ntb {
 	 */
 	bool msi_doorbell;
 	u32 spad_size;
+	u32 spad_offset;
+	u32 reg_spad_count;
 	u32 msix_table_offset;
 
 	enum pci_barno epf_ntb_bar[VNTB_BAR_NUM];
@@ -543,8 +545,10 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
 
 	ctrl = ntb->reg;
 	ctrl->spad_offset = ctrl_size;
+	ntb->spad_offset = ctrl_size;
 
 	ctrl->spad_count = spad_count;
+	ntb->reg_spad_count = spad_count;
 	ctrl->num_mws = ntb->num_mws;
 	ntb->spad_size = spad_size;
 
@@ -1567,21 +1571,28 @@ static int vntb_epf_link_enable(struct ntb_dev *ntb,
 static u32 vntb_epf_spad_read(struct ntb_dev *ndev, int idx)
 {
 	struct epf_ntb *ntb = ntb_ndev(ndev);
-	int off = ntb->reg->spad_offset, ct = ntb->reg->spad_count * sizeof(u32);
-	u32 val;
+	u32 off = ntb->spad_offset;
+	u32 spad_count = ntb->reg_spad_count;
+	size_t ct = (size_t)spad_count * sizeof(u32);
 	void __iomem *base = (void __iomem *)ntb->reg;
 
-	val = readl(base + off + ct + idx * sizeof(u32));
-	return val;
+	if (idx < 0 || idx >= spad_count)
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
+	u32 spad_count = ntb->reg_spad_count;
+	size_t ct = (size_t)spad_count * sizeof(u32);
 	void __iomem *base = (void __iomem *)ntb->reg;
 
+	if (idx < 0 || idx >= spad_count)
+		return -EINVAL;
+
 	writel(val, base + off + ct + idx * sizeof(u32));
 	return 0;
 }
@@ -1589,22 +1600,24 @@ static int vntb_epf_spad_write(struct ntb_dev *ndev, int idx, u32 val)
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
+	if (idx < 0 || idx >= ntb->reg_spad_count)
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
 
+	if (idx < 0 || idx >= ntb->reg_spad_count)
+		return -EINVAL;
+
 	writel(val, base + off + idx * sizeof(u32));
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

