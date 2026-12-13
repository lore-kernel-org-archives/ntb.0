Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179242;
	b=khLxOnIP9RcOdNSsXaTAFCrAp6hSFeg90HSNWfHW7w3tw4V8bFjhfJWhSc2QDfcI/DxX
	 5gJdfBH4VwgEB5QRpwG2p/Ho9b/RWZQrObN0t33RjFGAJ4IPA8p7xhwLzVyoMeThrn28+
	 ACE3GATukaAEaU0RVRCV/V8I0MMXHopBAV0yorGRoSJkDHP0NvSTB5aRjx1GMHFXuba5n
	 X+i5xr6JHide1txKi7BtdNjhUadoQTEjOojfhb2Wqd1KoIQgl+4N1SqthMvg17/lgXtcQ
	 iJ70rvA+o35/rGCGoWlOF16sIY+Oxy8d5n4kxPK8MnQXH/y0pXvpy/L2ui7kXoKEKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HGEh59G+AH2kCudWIXIFoRH/y8q8/GK2eh5zVAGDVyE=;
	b=zZtCTb8NmO2r1uyrzgo0O0x5oTzUaFSkke4oGicbWDy1HIzM3EL0oYoPdOHPjoMPxZ72
	 J9gA9HJGe5MfjfyJiOSPrldYgo+BgJtWovup+VngjBI+WKC8ymzGHZGLr75ZqIRdHKDFY
	 YjdqzGWhIF4r/6KChbOg7efJ+6kLQfPI5NN+l/uo8EApGGY/Szr30MZPDJynwaurhIsg9
	 qmOrqIG7TpSFGp0B61vNMLyBxJcqUHkRDtDirnv7mNj14fim2+fjEEwO0srQYpCWeOirb
	 3hka/waKrML7H9Q0DdDW6tMJOxdKCWJLCU/Rj4EZyMNiTjZD1kHyQAQvK2rUT1lfaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gArLRZdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9C7606A329;
	Sun, 13 Dec 2026 16:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gArLRZdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34AEA1F01563;
	Sun, 13 Dec 2026 16:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179242;
	bh=HGEh59G+AH2kCudWIXIFoRH/y8q8/GK2eh5zVAGDVyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gArLRZdWsoa3pJGNq/cMui2HdHV6NQ4uJBZcXFjUinVDH09jiyPhKf2dfjBAUPRBW
	 rm81HtYqHpfZZiHQ87C5y5lu+LzQVbG1bVAKxRRdSAXtjoS7FdhO7KZ5LBbv/uxn+H
	 qqoNWk/WPwi1PHPsRUGIE5cwsjIeXKOfgQ2Nq+N4iQrHmqSF6jLzA6Ub8N5Y2XfROl
	 jKlFqKauiW0AjGLozCmr9mS2miiPo3hbffE+4QS6u9h1MHPE9d1xi1tMBrYPVefhHG
	 A7JPu+gqBTug8A7JVuVsQiQ9OShmRGl5iH0QR3zlTH4346tQ9vaqUV05fbqitDlY57
	 Vp/H9Imm/RYRQ==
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
	Ye Bin <yebin10@huawei.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Arnd Bergmann <arnd@arndb.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 04/11] PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or duplicate unbinds
Date: Sun, 13 Dec 2026 16:25:00 +0000
Message-ID: <20261213162627.3282537-5-lee@kernel.org>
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

epf_ntb_bind() returns early without creating ntb->epc[] until both
primary and secondary EPC interfaces are linked, and epf_ntb_unbind()
is invoked each time either EPC interface is unlinked.  Unbinding when
only one EPC was linked dereferences NULL ntb->epc[type], and unbinding
the second EPC double-frees ntb_epc->reg and repeats teardown.

Track completed bind state with ntb->is_bound, check ntb_epc for NULL
in the cleanup helpers, and clear ntb_epc->reg after freeing space.

Fixes: 8b821cf76150 ("PCI: endpoint: Add EP function driver to provide NTB functionality")
Closes: https://sashiko.dev/#/bug/linux-44ad23c0-e3ee-4baf-9d39-899401cc5532
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase cleanly onto updated patch 3 (no functional change)

 drivers/pci/endpoint/functions/pci-epf-ntb.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-ntb.c b/drivers/pci/endpoint/functions/pci-epf-ntb.c
index 0d80c83fff36..80a06bb9f9d7 100644
--- a/drivers/pci/endpoint/functions/pci-epf-ntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-ntb.c
@@ -81,6 +81,7 @@ struct epf_ntb {
 	u64 mws_size[MAX_MW];
 	struct config_group group;
 	struct epf_ntb_epc *epc[2];
+	bool is_bound;
 };
 
 #define to_epf_ntb(epf_group) container_of((epf_group), struct epf_ntb, group)
@@ -958,9 +959,13 @@ static void epf_ntb_config_spad_bar_free(struct epf_ntb *ntb)
 	epf = ntb->epf;
 	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++) {
 		ntb_epc = ntb->epc[type];
+		if (!ntb_epc)
+			continue;
 		barno = ntb_epc->epf_ntb_bar[BAR_CONFIG];
-		if (ntb_epc->reg)
+		if (ntb_epc->reg) {
 			pci_epf_free_space(epf, ntb_epc->reg, barno, type);
+			ntb_epc->reg = NULL;
+		}
 	}
 }
 
@@ -1753,6 +1758,8 @@ static void epf_ntb_epc_cleanup_interface(struct epf_ntb *ntb,
 		return;
 
 	ntb_epc = ntb->epc[type];
+	if (!ntb_epc)
+		return;
 	epf_ntb_db_mw_bar_cleanup(ntb, type);
 	epf_ntb_peer_spad_bar_clear(ntb_epc);
 	epf_ntb_config_sspad_bar_clear(ntb_epc);
@@ -1862,6 +1869,7 @@ static int epf_ntb_bind(struct pci_epf *epf)
 	}
 
 	epf_set_drvdata(epf, ntb);
+	ntb->is_bound = true;
 
 	return 0;
 
@@ -1881,6 +1889,10 @@ static void epf_ntb_unbind(struct pci_epf *epf)
 {
 	struct epf_ntb *ntb = epf_get_drvdata(epf);
 
+	if (!ntb->is_bound)
+		return;
+
+	ntb->is_bound = false;
 	epf_ntb_epc_cleanup(ntb);
 	epf_ntb_config_spad_bar_free(ntb);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

