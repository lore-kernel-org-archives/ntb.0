Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006494;
	b=DC8vEouGN9JayjsEYxSxfvI3dMZ7+/cJhhuqObOib7zYGQUWNCJhXBnOp8w9V6qwiUQP
	 AK+DiD9rVCb3CySjoj2NTN7c5avOTgzaJMzV3KHhNZx95aXSvD0gB4pYNGwAs7XxuPCfO
	 6RS5Ya9aF1E1QMI9ABUUsBMW5idO8ui8rvZvysn5P15fc6mmx2KyVSkZ3CAz3xSgumAdY
	 kfxRUGmtigmVNvne6F5k0NG/lu2DP4Z08+RVH4KRadLJEkue4O93f3CiS+eQPjkTaTy+H
	 X8BtW18DnaB9K3+02G2Pv+ZtMo5RllyCJk9JQF+d5CqchWhiJyOWNm1inudf9WbWAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vDGIWvkJf1vISbLxh/m9hYhnuh68bhw4tg52QFdI7K8=;
	b=RHieztsXx9qN/S/lk0VM2sSdtwcxFr7Z7wtqEHZP9xmUUIB7tGFd6TJA7rFEZYrWaqDE
	 juUv7/dbXnAAME19YQqJjNxhQjDCUuqzep5o97Tw0+O3pakvvrV3mrI5hoyRRYZXxlTNC
	 mpn0MADB32fU23SuiJ/aF29p0ZprwR5O8wokIzXf90Qdmf86fJt+KdDf0m2udwW2Rlc/c
	 RpAZwqaTHxac7E8LCLr+idLBHPiDv7inNDClktBUxFvW2ScQkHu9AHMtrwGXrXGDiJYk+
	 /6IpKiKjcsor6ngjY8xKXN1Ar/HWrMPaWOvHY6lmING5rOjq/4vgETwNJgYPasag/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddzTYO5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDA8606A32F;
	Fri, 11 Dec 2026 16:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddzTYO5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81D11F01564;
	Fri, 11 Dec 2026 16:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006493;
	bh=vDGIWvkJf1vISbLxh/m9hYhnuh68bhw4tg52QFdI7K8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ddzTYO5c7Hl61+BN34FROKS1k0+w5v9B7r/uNAzukmPB5fAfHGlCyKgjaymMShOCj
	 rK34S3vhNSIk+2oBxNyKPa+Js34YwL6QGoxIrs9EOnpcaxd98hc2q0NjBdDqVxNlct
	 cCbSnb6Eh5AuuKu01iPra9CgHA4nEz6uFLjGm+MHDLTJwBj6Q3q9T9hDc8PASEG8J4
	 72sq93Z+nulLSuvxabssEhDcLZxuDvU0KjbzFh37te94ai5b75OGiO2+CvBBe+MEb+
	 5DHegldj6qhKqRjfsV/j3G/Z3aLUa+hczXWYfMD+iKD51y8JjDCEGA/WIT4K2moh1U
	 ABamXqgNFdhJg==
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
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Ye Bin <yebin10@huawei.com>,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/12] PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across both EPC interfaces
Date: Fri, 11 Dec 2026 16:26:12 +0000
Message-ID: <20261211162734.32596-4-lee@kernel.org>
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
 drivers/pci/endpoint/functions/pci-epf-ntb.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-ntb.c b/drivers/pci/endpoint/functions/pci-epf-ntb.c
index 39f22c5145c2..d918d050b68c 100644
--- a/drivers/pci/endpoint/functions/pci-epf-ntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-ntb.c
@@ -1722,7 +1722,6 @@ static int epf_ntb_epc_init_interface(struct epf_ntb *ntb,
 	}
 
 	INIT_DELAYED_WORK(&ntb->epc[type]->cmd_handler, epf_ntb_cmd_handler);
-	queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
 
 	return 0;
 
@@ -1770,6 +1769,11 @@ static void epf_ntb_epc_cleanup(struct epf_ntb *ntb)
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
@@ -1798,6 +1802,9 @@ static int epf_ntb_epc_init(struct epf_ntb *ntb)
 		}
 	}
 
+	for (type = PRIMARY_INTERFACE; type <= SECONDARY_INTERFACE; type++)
+		queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
+
 	return 0;
 
 err_init_type:
-- 
2.56.1.987.g2ec0ab4260-goog

