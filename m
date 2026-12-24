Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156027;
	b=JhNCNjCncLE5o0fGQEojbTnAqdZe3OBvvpx8IHNi0ZEaxsg7oFuQB66vtlLXqfn80Ch/
	 4ARVd3jxyymjXS0253KGVD8ACSDceu4macb6ortocOBQhdF506hp88MvrjpKmq200oELN
	 togOvTwVZwHjy8jTHtydg2JmToXO99OhfvmVl79NIZVoYIGl3iKXseEDOIQwMRZVw5Cgz
	 plWeP3aSOUyUCIr8kyyHbY/BZuXF/MlKUxviM7EKKtbgIvosXjm/8buxdCJjjfp2LTUWI
	 enctCScPoILfTqMLwotOkf4rPAI/Kd5Ib7uRL9/Yj96aKwD9Krd0b1GwIMvD5B1Av4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156027;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iRlZ+o8OFzSwLZ49ugnq4gwZ+PSaYInUUQNw6+ZUtS8=;
	b=UojatfQGlMOYxpSqebFhCAwFpHH1lpEf2Iir6GjkXX2C3TA3H4CIFqJsrGh4kaL/nJh4
	 XJc6Krrtv0YraVVlN0fAhhe0cDUBMYXz+2qyRTCiJGxHZXc23P1Xcss9Xtvs6wUTGWNtn
	 IIEhsIYQDhCNFEmCjWRmsUYFoIy2WwrykWC7TQtQNIUvPoyQ/APvnEOOnNOWPuQjhIQ3x
	 tppYbexMli9B0KGaz1uN/EDeCYSHprLOTKvx9XHYki4JuClocC0JEaeGmOedoaMVcpgp6
	 5sEE1NyiwGqNrMmiaAJc9qOQxkivWD1fniFSMyXw7aOt7Jzj0oZ6JABQXqZYCELVgXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmXXhrJ+;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21890606A31A
	for <ntb@lists.linux.dev>; Thu, 24 Dec 2026 23:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmXXhrJ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iR
	lZ+o8OFzSwLZ49ugnq4gwZ+PSaYInUUQNw6+ZUtS8=; b=fmXXhrJ+exTq35qOVY
	Sq9Hayj5gIKmx7jPxfmcGGoBoq/UHTCUwWNyUknxiaxh+bUescNjdtpbSCnFc+EI
	Sa7sRQPPQkWj+h+ikk3wtjQdVl9nnoHZGVzLQtXuOI3Hs3+8Jw9YbXlGiw6psBlz
	v5qHjoviTd8T2wcd3QHph4J6o=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnoaGeri1rh5DzNg--.32671S2;
	Fri, 25 Dec 2026 07:45:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jdmason@kudzu.us,
	dave.jiang@intel.com,
	allenbh@gmail.com,
	mani@kernel.org,
	kwilczynski@kernel.org
Cc: kishon@kernel.org,
	Frank.Li@kernel.org,
	bhelgaas@google.com,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: endpoint: validate vNTB memory-window indices
Date: Thu, 24 Dec 2026 23:45:34 +0000
Message-Id: <20261224234534.2358122-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:QCgvCgDnoaGeri1rh5DzNg--.32671S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWfJw4rZr1rAr1xtFy5Arb_yoW8Zr1fpa
	9xCFZ2k3yUtF4UJr13XrWkuFy5uanY93y7Jr9I9345ZanrGF1rCa15tr15trsrXrWxX342
	qFy5Xwn3XFyUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQVy3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzx-4B2strp96iwAA3p

The vNTB command handler uses the host-provided argument for
CONFIGURE_MW and TEARDOWN_MW as an index into vpci_mw_phy[] without checking
it against num_mws. An invalid command can therefore access outside the
memory-window array.

Reject out-of-range indices in both command cases and return the existing
command error status.

Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU/KASAN KUnit: valid configure and teardown controls pass; U32_MAX faults in the unmodified handler, while both invalid commands return COMMAND_STATUS_ERROR with the patch. The production kernel build succeeded.
Patch and validation summary: https://gist.github.com/shaos26/c7bac7b45fd127e2869364448c076da1

drivers/pci/endpoint/functions/pci-epf-vntb.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
index 42a3e106c6536..8908b9dd1b026 100644
--- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
@@ -364,6 +364,10 @@ static void epf_ntb_cmd_handler(struct work_struct *work)
 		ctrl->command_status = COMMAND_STATUS_OK;
 		break;
 	case COMMAND_CONFIGURE_MW:
+		if (argument >= ntb->num_mws) {
+			ctrl->command_status = COMMAND_STATUS_ERROR;
+			break;
+		}
 		ret = epf_ntb_configure_mw(ntb, argument);
 		if (ret < 0)
 			ctrl->command_status = COMMAND_STATUS_ERROR;
@@ -371,6 +375,10 @@ static void epf_ntb_cmd_handler(struct work_struct *work)
 			ctrl->command_status = COMMAND_STATUS_OK;
 		break;
 	case COMMAND_TEARDOWN_MW:
+		if (argument >= ntb->num_mws) {
+			ctrl->command_status = COMMAND_STATUS_ERROR;
+			break;
+		}
 		epf_ntb_teardown_mw(ntb, argument);
 		ctrl->command_status = COMMAND_STATUS_OK;
 		break;

