Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006482;
	b=SSwYFcfyJsMswcF9yqViHVRwacn6UJDjRWpSl9FPZZ5pNtyfEdB0LLl1pnHWKKys9acI
	 +ORhllUE7/ZgVwDpyVZ+u9ceVBdHfYhdF3MFr7OYtBg6arjGdj+9JhotAOdqP3rtCB5lK
	 mYq18jPWp1ZBZ6JilGRpU/syQxa48477EGqtqXURm4i1f2QjEJZfyGSkU/DDHrr1BmeEb
	 OVV766W58PmOtUTCD+y5mp0z8vwTAkgTtNzdJ8pb2pQ6/cYvCZ6lHK7a6xbDqasDk+qp7
	 Omu1ENLxNxGwKqyFKuXanf93EZFTkG4yTQ/2Os4kvBiH7Mec+9WSudJDAM+Kpw/bDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DCJVzgRGq2tXKYJomk2VqAWyzKaMy4yqU8+jf8drceA=;
	b=BOE6vMuQdS+HE2/lUWuBPyBZM+ly7KI7MUq4Yb30qALPk97J7GoAUz+Y8mo+s39fulX4
	 zB735wNO3JHcwbJ17B//fsFvpLjuJdqT0I8p93JP6TinTfGDElz91vhIyG74drlN/Cfw4
	 YzIj4DmJLS/jrvtCdoACdQ6DflPIiphSvL1GfH8qMIJLukiOcqVwgWLCMoU2xABcUXh1y
	 y82pEOx/Ijt4/OVtCMrd1xdIW0CihAKUdh/bd0Sqi5hEc0Ai0Y4aNDRvSwOAhwOeEtn/p
	 tq+1a1ezAS2a4SFd1xWfntqzwTzchyz1ho7P3ujn10JJUQeYRbis5sMfFHFR9CMDKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxBIkWJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A86606A31D;
	Fri, 11 Dec 2026 16:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxBIkWJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DCEA1F01563;
	Fri, 11 Dec 2026 16:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006481;
	bh=DCJVzgRGq2tXKYJomk2VqAWyzKaMy4yqU8+jf8drceA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxBIkWJmthrTiLwXu5Gz5U/yT3aPZyRXfxxRZKIXknhvFaq6JY/c/UyjQLhBiUOME
	 Q0NfSAF42i6PEnLSrYNAQDbYqzi6KKlmau+w5pbrYNQdK81/WDSCfn+Chih0eDkWV2
	 SxPvJ3heJ3LRwo8BsIEOtUsrPQdjnO46hObGEjxucH6NLhEMdTvvD6BN1Glvh4lTPD
	 Tos1xLCX/ng61/V6lh3A8t0MWIMGjhdMqKYt9fJT855ZU9Ec2TZag+E0Nk2ZrTpUCD
	 FhnTf1jx9EPJoAN8dtGBeU0QTmFqDfrE95x3yyu5XNutKZPAQ9xC0ft4qowidUWPYH
	 M7dT2XLVO60zA==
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
Subject: [PATCH 02/12] PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad BAR allocation
Date: Fri, 11 Dec 2026 16:26:11 +0000
Message-ID: <20261211162734.32596-3-lee@kernel.org>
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

