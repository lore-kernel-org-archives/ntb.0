Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006473;
	b=UMn1Gj0b2YOxjf8OLSz9TUTvrQhfHnvkbb1GIB3m65tQ5S3HMIt17rLnue4CT9Xwv2v4
	 j1egLp+E62E/pJB0b4v4gsvjBA/i9wsFvVc+R+mWZWpOqtT/o3o3jkGDzq6Qn6F/Oe73V
	 z2012Rgk6YtHG/8wycj0Lf+2IjF48Mn+TFMl5M6rHCde5pOoyrTm+8GX4MiSwI7C8mUZ5
	 Twxr2gUvurWsBWegW+i/1RomImT2yk6sXtDNkXoMISKsTWNNvzrRZiwDFiU9spjclblQb
	 mmOeWDEmWxAIay/faOdRt+5ZYkovbI8qGaLVvezGkVLNMqS3FQjsOP1K5+alruclPtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4BWwVO4BKAAyfw+EB613lZsZGsKENUrd4/owV+9t7ck=;
	b=sclGq+dIuI4dqH4ZypVZFQtusftE0M1e6mUAzIwqmA9cbsTD8EGkrCVjy5IV3jZe2kQw
	 /He37z/gox6GAysyUiL9w1LvMNh/e5UJF4uh5XeFBBmbfaUbcqKEzj4zeJqY7qfbUstDK
	 NdeDk9Y81wo9CsOT6VtTczvSj1l2KCB3kEUTqgSRNmwPYyRD0ETphAfXKOEJ5KgMRHE2A
	 YRIcFwE+maq9AU3CIzGsTltYAv3CiRgKRF8omk9sBTolmpI0HoXJTen3B8c+FGfPM2LqS
	 gburrq49YVXU60B4VL3+CZTbQt6J5To/tSZ7NYjm8vqYN4KbqQ7K0v02h8n24Qvi7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEoAGc6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C985D606A32E;
	Fri, 11 Dec 2026 16:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEoAGc6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16ED91F0157D;
	Fri, 11 Dec 2026 16:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006473;
	bh=4BWwVO4BKAAyfw+EB613lZsZGsKENUrd4/owV+9t7ck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nEoAGc6jKdqk/18o2ziGodFaFBBBzg3gDnH2EDtv7eIeMhkVBf3JnLD5aMCkJgGU9
	 mI3Rw8adRb8TAj/elWnFxeyH+b7hX07glFOXD4LT54Y+Fci4GujJ94OCZ+AwpP5y2w
	 nZVGzPr1gYy8Vx101j0iw49MH88/YIjQa/0DWykYghSRYuICn+rb4/Iw7yKHG0BiUD
	 yI04PQy+Jwvc7u15ICLQNKPVv0NDawTM3WnhFqlV1gVXXyif76lB2WHljQzhdGbLiQ
	 r+o8ddAZFJJ0uza5bRnhfQoMHZKvbBV2UviB8IAjqcJ7ml/j8EnQoT99SaD0pM6KyK
	 aJ4YXk+jR6Ypg==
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
Subject: [PATCH 01/12] PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and bounds-check scratchpad index
Date: Fri, 11 Dec 2026 16:26:10 +0000
Message-ID: <20261211162734.32596-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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

