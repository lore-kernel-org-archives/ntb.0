Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179216;
	b=Tn2Y0zKIaRc535geiDCL3D9u+C7pDV6nWx7pUJMLn/MynG046SCqTMr9F+jMMAIgUdLN
	 ozLmmVqlr5mlDJ2foP9cedQ69e0+gIj2Zm1nIpkBkPd9jWh6of3swMlydq+rFX3KRkjtw
	 B/xn5m9OCjSNiCk43WNu0jIXC1oPjkjl1YQTucAOVv0KLa0AWyH6lBWURBPAexsJRXNxg
	 0VS6Ts87neRYaGsb+6no0RfnEkdmb1A49uYD00sROOPYCBw064Nbj8eYH3OJbWbL2VNHv
	 LOLElB9F1opbNy5ohWbwaUhEoXsBGfSds86pREO3SRplfHBeB4MQdbK8Bl0lLo62jbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JSBQ3pJaAjD+pAbJMLfs58zhwI3ZXSlhG6HZbJ+eBuo=;
	b=eEL/X4M1K8SWI7YQUSSWFY4TCAACbVp6+CmeF4a8lstgbnwMb8YRQQNu9+wdTmFgN+4F
	 nkhP+i79H22/CBCU+GfzXkCF69FNfDfS5ramvM3M9ZN4001xgTiiK6EfXL7a6NBRxU9b1
	 IX8Z6ua2cyiEIK3t2bKlApFedsDEKwYmNdJ23FZTtxBbResKKb4J+GRm9+HwuNrXcvhZ7
	 x+RexN7wQBJIM+aWBVA448Fyg1jAEujeBVUkm4+MCfg6pQduj99aMQifatS3fWeiUWc1o
	 wA8yPIxEWKOx5cAn4xHDpHx2/B+L49WkoK9dBf65BQNwT0GEsxE5IxTXkdsmVkSmnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7CwQVhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89567606A327;
	Sun, 13 Dec 2026 16:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7CwQVhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2E91F01562;
	Sun, 13 Dec 2026 16:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179216;
	bh=JSBQ3pJaAjD+pAbJMLfs58zhwI3ZXSlhG6HZbJ+eBuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q7CwQVhyIh0C2DmtvjGynXDBF99gOD7AIaJcVfCNd95gxW1zl678tnVLlu0Hcgw4v
	 TWTfxJFFueytb4hrnhGqfZcpvzitfFODeejGCpMnPaZF9xUhe/FaHadPB2yYsQidtP
	 klxBkxVnjesjv5GfKSXdi/wF+GuIpQqapVu0AaL374bH9Z4BFg5Qe1kN4FMR6UEifj
	 CRXLc2mJjWq9nZZLpeLzPLH0lVtsErJH7a5WHQOvW9ofnWKefaZaXYmVH2s0nQw3Yf
	 zkrhG95WStoHv3QvA3vtOfAhNOjKQr3wdgYhCFesDdi6GArpSLxK3QTAi84WvoCDbq
	 U71yOvvDGEeDw==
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
Subject: [PATCH v2 02/11] PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad BAR allocation
Date: Sun, 13 Dec 2026 16:24:58 +0000
Message-ID: <20261213162627.3282537-3-lee@kernel.org>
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

epf_ntb_config_spad_bar_alloc() multiplies spad_count by 2 * sizeof(u32)
and adds ctrl_size in 32-bit arithmetic without checking for overflow.
A large configfs spad_count can wrap to a small allocation, causing
subsequent writes to overflow the allocated BAR buffer.

Use check_mul_overflow() and check_add_overflow() before calling
pci_epf_alloc_space().

Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
Closes: https://sashiko.dev/#/bug/linux-4dcc4284-e8d4-4cbe-bff2-51af7d50e6b3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/endpoint/functions/pci-epf-vntb.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
index 5625a48b1a3a..0e07615325f6 100644
--- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
@@ -513,7 +513,7 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
 	u32 spad_size, ctrl_size;
 	struct pci_epf *epf = ntb->epf;
 	struct device *dev = &epf->dev;
-	u32 spad_count;
+	u32 spad_count, total_size;
 	void *base;
 	int i;
 	const struct pci_epc_features *epc_features = pci_epc_get_features(epf->epc,
@@ -529,9 +529,11 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
 			    ntb->db_count * PCI_MSIX_ENTRY_SIZE +
 			    BITS_TO_U64(ntb->db_count) * sizeof(u64);
 	}
-	spad_size = 2 * spad_count * sizeof(u32);
+	if (check_mul_overflow(spad_count, (u32)(2 * sizeof(u32)), &spad_size) ||
+	    check_add_overflow(ctrl_size, spad_size, &total_size))
+		return -EOVERFLOW;
 
-	base = pci_epf_alloc_space(epf, ctrl_size + spad_size,
+	base = pci_epf_alloc_space(epf, total_size,
 				   barno, epc_features, 0);
 	if (!base) {
 		dev_err(dev, "Config/Status/SPAD alloc region fail\n");
-- 
2.56.1.987.g2ec0ab4260-goog

