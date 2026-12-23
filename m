Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027893;
	b=Qgbnfdr1e6UgXMhBIpGq2aQXciV6KUwUfA0rd+ouHyxAYsa4gAEPvE+mDagJ2HyRtg19
	 dGdiAqTf018n3ObRu+dkhXFYN2E/XRG8MkiUXgWPNHQY6442nGtmNojCZ/hEYtU7+XqUg
	 kj+o+q3AiMgj+iAaPgj762N42td7N2JUwMoiQLpE6LdGgEua28zeAInNHvDo9NuJtCxs4
	 /Zz1X/IQQJ08jN900Bet08bWhdcAQrhsepozGeiNbHWoMLdxjYW1g0H12vgkI0yp3Q37f
	 SKWV/WrB0GWpaaNoJvyCtA8cwFUjNzDyeLjRRdd/yBu5vmn3XLKg1qCHdq5b8zvtFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UHn7s9AFSinvRmPLydEVQu+/4DfIMc8LzzEFzrFlx94=;
	b=jhPBjd/RmMMEZ+f/r4CARWiYXeMAWa87ptYGwvXf08cLJJL1DH/9SADJyrbb4vn/zQtz
	 zjuwipTIDzM9od1+faC+DXX6vdN46IS0BUNKH4yts+BEa5LCwgmEfIyo05+9COavro8Ji
	 zPibfX9VjDvxMRBXm5uVCqfXOqMku+evqcXTN+fZnLqwgUuLw+UzYoLpy3qmU+lCZkUvb
	 S/LLvu7bZn1umIrQ67bj/14b2z0SyW+Zzb1Wi3YALzioXMotKCr7somtSIatgk1TL37xQ
	 LNGVw7eZgNT2OaGKOx9siIXWoJgyMOV0/Gt9a/4khzh+d13WtzXb7CDydWsraGtiQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyhEpR3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84364606A31A;
	Wed, 23 Dec 2026 12:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyhEpR3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54031F000DA;
	Wed, 23 Dec 2026 12:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027893;
	bh=UHn7s9AFSinvRmPLydEVQu+/4DfIMc8LzzEFzrFlx94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OyhEpR3E2ZuLRj4dZUKaDbSu7d4UM7vRzJvQOVw+zKFgQ4bbaqoC592YcwLdRMDqB
	 lMwcxUPML/sAbEIhJS65yOC/MBEkmiGD4NsvwmSLb8lg5gwaItmVucWrmxVk387Axl
	 xlzMrkG0Y+lP+Vl+xGvkr1M/va1LLrPUf1qf+1itjsnhD6JOZItnQ1oCdD6+mFrZ6r
	 oQ7IuQrb9SEGu6PG47X3Z5ItopW1T8LmC34HKxcWoRJkiZLC8YEZ5Af4GFBQ+8SMr2
	 YJKPWLq0OQeiQcIrPOyjU3kDwzVZtzpyUspHAJbaIXP4j0BazdwrhlLfQYlbQEpKnu
	 azBP/cvwMrGuw==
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
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Arnd Bergmann <arnd@arndb.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across both EPC interfaces
Date: Wed, 23 Dec 2026 12:10:17 +0000
Message-ID: <20261223121058.1406652-3-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Drop redundant cancel_delayed_work_sync() from
   epf_ntb_epc_cleanup_interface()
 - Trim stale workqueue mention from epf_ntb_epc_init_interface()
   kernel-doc

 drivers/pci/endpoint/functions/pci-epf-ntb.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-ntb.c b/drivers/pci/endpoint/functions/pci-epf-ntb.c
index 75944729d434..b6aabc16b188 100644
--- a/drivers/pci/endpoint/functions/pci-epf-ntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-ntb.c
@@ -1668,9 +1668,8 @@ static int epf_ntb_init_epc_bar(struct epf_ntb *ntb)
  * @ntb: NTB device that facilitates communication between HOST1 and HOST2
  * @type: PRIMARY interface or SECONDARY interface
  *
- * Wrapper to initialize a particular EPC interface and start the workqueue
- * to check for commands from host. This function will write to the
- * EP controller HW for configuring it.
+ * Wrapper to initialize a particular EPC interface. This function will
+ * write to the EP controller HW for configuring it.
  */
 static int epf_ntb_epc_init_interface(struct epf_ntb *ntb,
 				      enum pci_epc_interface_type type)
@@ -1727,7 +1726,6 @@ static int epf_ntb_epc_init_interface(struct epf_ntb *ntb,
 	}
 
 	INIT_DELAYED_WORK(&ntb->epc[type]->cmd_handler, epf_ntb_cmd_handler);
-	queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
 
 	return 0;
 
@@ -1761,7 +1759,6 @@ static void epf_ntb_epc_cleanup_interface(struct epf_ntb *ntb,
 	ntb_epc = ntb->epc[type];
 	if (!ntb_epc)
 		return;
-	cancel_delayed_work_sync(&ntb_epc->cmd_handler);
 	epf_ntb_db_mw_bar_cleanup(ntb, type);
 	epf_ntb_peer_spad_bar_clear(ntb_epc);
 	epf_ntb_config_sspad_bar_clear(ntb_epc);
@@ -1777,6 +1774,11 @@ static void epf_ntb_epc_cleanup(struct epf_ntb *ntb)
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
@@ -1805,6 +1807,9 @@ static int epf_ntb_epc_init(struct epf_ntb *ntb)
 		}
 	}
 
+	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++)
+		queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
+
 	return 0;
 
 err_init_type:
-- 
2.98.0.rc2.307.g244b56dba8-goog

