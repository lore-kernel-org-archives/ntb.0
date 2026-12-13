Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179230;
	b=ZrXof0Rsdx1QBzz5nnk/1vm3r7rFQUno9Kc5aUBpBv/rSfW+ktl55ADOdXMbQquITBqU
	 WlsmuOrvdBbw27DbLdfDdSTygEBqJkkA/V31PIEC8fphj2FWuA3CMEHUsEjkuxpIoPHF0
	 zO/AdTc+TNQxM38TNshIHxt7HfhkCI5cg91N5MyIhH74/H4ki/LXQVWpySQUnDNvkbA1N
	 wHr05CZWXi/zl1zxjU2iiiOLtJUx90HoP/btxYqqA6EndBL/5o4f7z4AaP6+55fiWX5jm
	 zS3pDRAFFlt7g+2OEtFSRSgKLZ1jaL4VJL320LT2dAfz7XYvB6L1vV9K7g5ZqS0XX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W2/dyj3xdpYPZnMrn3XfebABI1y/6VMKgrmbld4c5Pk=;
	b=VZS1EBpHHdi5hfcaPA7i3a3o6Fy6eJgN0voVoZ67iJdQ10q/XchZ+Pu8U52a5ShCabDZ
	 Sk5KgHgELgCWYPdlL+SBLucfmuPVcRVaEI6o6BEU22fkWIdwZXZJ4PEwIPYRbYzQfdRL1
	 w4ejd6aCxMrhkUkQbUGr0Vy5ZGck3MUta4Ia2VMnGYRtj4CNPPaftpHHakNyEmRw9E5DU
	 Zl7Rk2WFRhFrJ5tVwvJ4VIJOAS/stceoHtXW4IN3xrmSlMuSaeRaEON6NphWI89Gqvcc6
	 WFB4f4c5EiZVmN1CDp9OtWiPljYUUu8custXzmJTx3i+NwwHQ7ZhwymEFmiSW+5UlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bICx+TJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D167606A32C;
	Sun, 13 Dec 2026 16:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bICx+TJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A391F00936;
	Sun, 13 Dec 2026 16:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179229;
	bh=W2/dyj3xdpYPZnMrn3XfebABI1y/6VMKgrmbld4c5Pk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bICx+TJs8W2SUEqlg9fwkano/vPsKzmnP4RcrjA5M9ZhUIZEKUq1dHTgSIfF1F0MI
	 b0xuAqOpfIlEGOEdVnEMcTuHBH/Ovvv1+FilxCcg6OJoCG58bpma12FLtPMULZPsiL
	 1yv0/uHsQNlVhu8C8l6kS84H1ny/tNI3lOS8BuCHvC+oggThjW8X89jrelW4zYVnMA
	 TOk/2t6ANq41FG6aoOE0YClrXv3vrv+uYKVq9zScJKuNhHXMr8XOz/yXSb6CUKv5sI
	 sTzoIZ/y+M3QKooS9n2ddcxZE1osUOUYZkBFZyN/OjP4XjdPoqltaAtseIb8moI3G5
	 lTIYao8W9+Ybw==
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
	Arnd Bergmann <arnd@arndb.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 03/11] PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across both EPC interfaces
Date: Sun, 13 Dec 2026 16:24:59 +0000
Message-ID: <20261213162627.3282537-4-lee@kernel.org>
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

epf_ntb_epc_init_interface() queues cmd_handler for the primary
interface before the secondary interface has been initialised, and
epf_ntb_epc_cleanup() tears down the primary interface's BARs while the
secondary interface's cmd_handler is still running and accessing the
peer interface.

Queue cmd_handler only after both interfaces have been initialised in
epf_ntb_epc_init(), and cancel cmd_handler on both interfaces before
tearing down either interface in epf_ntb_epc_cleanup().

Fixes: 8b821cf76150 ("PCI: endpoint: Add EP function driver to provide NTB functionality")
Closes: https://sashiko.dev/#/bug/linux-d1200ff8-5e7d-4a30-a845-6fb489220d07
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Drop redundant cancel_delayed_work_sync() from
   epf_ntb_epc_cleanup_interface()
 - Trim stale workqueue mention from epf_ntb_epc_init_interface()
   kernel-doc

 drivers/pci/endpoint/functions/pci-epf-ntb.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-ntb.c b/drivers/pci/endpoint/functions/pci-epf-ntb.c
index 39f22c5145c2..0d80c83fff36 100644
--- a/drivers/pci/endpoint/functions/pci-epf-ntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-ntb.c
@@ -1663,8 +1663,8 @@ static int epf_ntb_init_epc_bar(struct epf_ntb *ntb)
  * @ntb: NTB device that facilitates communication between HOST1 and HOST2
  * @type: PRIMARY interface or SECONDARY interface
  *
- * Wrapper to initialize a particular EPC interface and start the workqueue
- * to check for commands from host. This function will write to the
+ * Wrapper to initialize a particular EPC interface. This function will
+ * write to the
  * EP controller HW for configuring it.
  */
 static int epf_ntb_epc_init_interface(struct epf_ntb *ntb,
@@ -1722,7 +1722,6 @@ static int epf_ntb_epc_init_interface(struct epf_ntb *ntb,
 	}
 
 	INIT_DELAYED_WORK(&ntb->epc[type]->cmd_handler, epf_ntb_cmd_handler);
-	queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
 
 	return 0;
 
@@ -1754,7 +1753,6 @@ static void epf_ntb_epc_cleanup_interface(struct epf_ntb *ntb,
 		return;
 
 	ntb_epc = ntb->epc[type];
-	cancel_delayed_work_sync(&ntb_epc->cmd_handler);
 	epf_ntb_db_mw_bar_cleanup(ntb, type);
 	epf_ntb_peer_spad_bar_clear(ntb_epc);
 	epf_ntb_config_sspad_bar_clear(ntb_epc);
@@ -1770,6 +1768,11 @@ static void epf_ntb_epc_cleanup(struct epf_ntb *ntb)
 {
 	enum pci_epc_interface_type type;
 
+	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++) {
+		if (ntb->epc[type])
+			cancel_delayed_work_sync(&ntb->epc[type]->cmd_handler);
+	}
+
 	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++)
 		epf_ntb_epc_cleanup_interface(ntb, type);
 }
@@ -1798,6 +1801,9 @@ static int epf_ntb_epc_init(struct epf_ntb *ntb)
 		}
 	}
 
+	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++)
+		queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
+
 	return 0;
 
 err_init_type:
-- 
2.56.1.987.g2ec0ab4260-goog

