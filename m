Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872279;
	b=uTm7ZzyfdifucQXSYLJtxq+7BLh/DBZprRNb8RgmT9Ef3mgbRUqm/IX9a5uHhQXcHcce
	 +CxHaLdOCBZUcUrzqvTrkV+0eNSRFfVAzpEYjoKySSdsDZ+7e+nTPjAF9FBbrPdaTZ99/
	 He0q8GuDR5J8tpcpjuZtTC72U+rK5QUjoO6Lm0w02FElMw5wQQMI0JAjMEdRGKSCAWB1e
	 IIl6vz9/WYD1xpNeNwkOAqQLk7bOftaYm4+aTDe28SV5oWBWMwdeE13vP9+iDkdk0xwH4
	 UwkZocLUvsmN50IeN8nezN+lra40MZan6t8uV6aSIYAR7fRlsdrgpFLlTx5B/jbzRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
	b=DkTqFyXU/9X4o6LYYgn1vXEqIRD+NS9Wwj20TRhqstT12bVUEkyOA/7xJkOGfkDQ/A9d
	 WWrxNLHCEHn+dpo5Bjv40QKdHhIeQAudonksYEf9+W3IqCSyZY6F6uae+o5i9/Vauuq0D
	 aMmRF53JagScVr5Oqq3GcLxLkbGryvqWdCOFlYEF82SHUhetMIrL9cgDWebcNH918sWXv
	 eoznbXWc/u2tQ2gpEOVTBvuyo3nNug3yvTNcakbWzuDPtmftDPoBhmFkS0xXNQRRYTAAw
	 odb/8Eo5CQ4Ncfi3SXe/gqwpg3ZkWNC23fmrtl4OV1mxB2qeYEK3CzlxC0GhNKNESTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIGJU7Y8;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8843606A33F
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8843606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIGJU7Y8
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11317315e9.2
        for <ntb@lists.linux.dev>; Wed, 09 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872277; x=1797477077; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
        b=LIGJU7Y8j8dGXUpvHdX2qEERn/VZKRwbxM8opjkw4TaJUzXQGAvXhCHbyPrQAn4Lmt
         71Jly8ieYkXveBL46Lta9my5pddmIyAXfT5BNi9ogbCS5/ZDNJCL8dBU+25H/rLAiLF0
         aXC2GvvDm8tGCqcnsR9x0EgdrzHrBpxhDAg2oqXLZgtwY3gFN6DA9Y2uTut7g00356DK
         1xdPndD0PvvXqp6dGnY4eQ8Vxp89f9joxqRcQRs7yQkD60ETeoX+88nP9qUbd391O8lW
         dNiy0ybaEyHQW/DUV8Rfq1TdzKLE68Xg19WTnNT5iIysrd+ATmtczcy3bQSvCUA3gUAK
         fkpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872277; x=1797477077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=14ibCe5sBx7sSURLkRUXoekvIVFZ/JZLhFBQ2yng8Ak=;
        b=oi8wlNoy0JjghiOJRhLHuoeTHbsgQctdFzvu4HmANQL042H+W0oUxC+Gyrgdaxw4gx
         dVUu3gydzKs3VJbyJI08sPycle0M7n/dbvlUfttFkIC2evDBmbFMkje2p0yYpIGyJLJd
         KlgxZouUFv8wNGV/zBVJJpZhFSm+oVDCWaYKRjOJY92A8BnlzQGRafTAW8iKqwm9HlKb
         xLZTQCI+vI1Vr3hZK4J1a9dOE4KLn52fhD483XIi3c0Cwgc7Ye1hMGt6r2nq71Z9I8ka
         gyqOPkAn0PANp+alqQXbRr81uWC2zUA98+0DjKP0dos2fRQbEqGXpwgu9bk+OnuR5HAh
         auTw==
X-Forwarded-Encrypted: i=1; AL+hErEGyQAtDnJZUd7Dyl7AKD9KLpSuIhPxbTWPDVqXCLyLMRDbZsbN4UpN5e1p+rMAAcSt5uw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+PT93/6qm4BXEC/CM7Mg2JRs1FfY30GbGwRFrSjB3MI5o1B660
	JKiR1B2poLcZyAgm/rIbqocP7chzs21cT8K+BeyC3Hfcxu+YsHu3TqCf
X-Gm-Gg: AZFdTZdQhZrUgzuj20Z089B35kACp6SI5497WZcWyKdoan2HXnDtLPNfv3Qk3MZRm40
	Y0fS1nuUolmfDBTsGaJ3iE6bT8w78aHIdeKgg7mN5OGwzO8OFRr7HQt5OwDDlJkspred1UhZ1zG
	RUqpqhXCwcnkpE1AjlMaE1edX6HfCyY6fZqsfaP+rub/EIBn0IzRR+z5IW+1j7ccjYeMToF792q
	W1NDSBTTuTXMj9s9Z1obZ+AF/4GajzdDPNTDHeYLXJ6fkAgMxNdsJzxW3oPMKXD3DRMynbhkhQw
	pEeF69BYQWPnmY0xCiOZ9zhFQP7tKl7HyZbGmCqOTCXu526FrYRzOnWornELnrTDd7HcfMWkJHz
	mC/3z21Eg2fwUIT24o56q2wX73tYvm+3ypN9VHkT8JGY62ScsfadNfo4maiISdJCKUcRgeBi3or
	O5ZOSDhRhGEsetf3S3U9/+wvrs4cahW5yq9z+RQRwjlRFftM+8/Ls5WUzqTYhaOfMTVFIvPohGC
	Nq69ggIgntJ6WEuVpNLO5ukL7qhuZwxg/UaKSXTx5hIzlOuE+6hWKAnyfTSHcvvmT7SO7xIoSn/
	TtZKqEhFhHu5cdH183VHIsSLE1Z7Gio+Hdi5m73lLg1TV802wkHXXDL4FkAqj2eNhae5JNCzO49
	hlr8uBh8atN1YM19OM8tVgdKP8pzhzpyosvqMtcj6MF9j/NYc35fMX4cKHND6IZLpyiaDvODuWY
	bQq+y0+AuUbczcvdWqr/J1Vu2uP/MK0rZ/6A==
X-Received: by 2002:a05:600c:310b:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc0ed41087mr88549525e9.16.1796872276921;
        Wed, 09 Dec 2026 19:11:16 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:16 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] NTB: ntb_transport: Check that the peer still holds our link info
Date: Thu, 10 Dec 2026 06:11:03 +0300
Message-Id: <20261210031104.2544-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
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

From: Dave Jiang <dave.jiang@intel.com>

The scratchpad handshake has no ack. A side that has read a valid set
from the peer finishes setup and stops writing. If the peer clears its
scratchpads after that, for example on a link-down it sees later than we
do, it waits for our info and we never write it again. Only a new link
event on our side would recover it.

While the link is up, repeat the VERSION check from the link event path
once a second. A missing VERSION means the peer has started a new
handshake, so set the link up again. The cost is one peer scratchpad
read per second.

The check needs a peer scratchpad read that returns what we wrote. Read
VERSION back right after writing it during setup, and skip the check,
on link events too, when it does not match. A device without such a
read then skips the check instead of resetting a healthy link every
second.

While the link is up, the check wakes a CPU once a second. On an idle
system that costs some power. If it matters, the timer could use
round_jiffies_relative() to share a wakeup with other timers. Or the
check could move to its own deferrable work, which does not wake an
idle CPU.

Seen on qemu-ntb with one end's view of the peer's link state delayed by
300 ms: the peer finished setup against our early writes, our late
link-down cleared them, and the link stayed down. With this change both
ends logged the reset in such a round and set the link up again.

Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 40d1fdf36..8ee52dcc1 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -255,6 +255,8 @@ struct ntb_transport_ctx {
 	atomic_t link_is_up;
 	/* NT_LINK_DOWN: set by a link-down event, cleared by link_work */
 	unsigned long link_flags;
+	/* Reading back the peer's VERSION works on this device */
+	bool peer_check;
 	struct delayed_work link_work;
 
 	struct dentry *debugfs_node_dir;
@@ -292,6 +294,8 @@ enum {
 #define QP_TO_MW(nt, qp)	((qp) % nt->mw_count)
 #define NTB_QP_DEF_NUM_ENTRIES	100
 #define NTB_LINK_DOWN_TIMEOUT	10
+/* How often a live link checks that the peer still holds our VERSION */
+#define NTB_LINK_CHECK_MS	1000
 
 #define NT_LINK_DOWN		0
 
@@ -1097,15 +1101,21 @@ static void ntb_transport_link_work(struct work_struct *work)
 		return;
 
 	/*
-	 * An event while the link is up. We may have missed a link-down the
-	 * peer saw: it then cleared its scratchpads, including the VERSION we
-	 * wrote, and waits for us to write them again. Otherwise leave the
-	 * live link alone.
+	 * An event or the periodic check while the link is up. The peer
+	 * clears its scratchpads, including the VERSION we wrote, only when
+	 * it starts a new handshake: on a link-down we may have missed, or
+	 * one it saw later than we did, after it had already read our info.
+	 * It then waits for us to write ours again. Otherwise leave the live
+	 * link alone and check again later.
 	 */
 	if (atomic_read(&nt->link_is_up)) {
-		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
-		    NTB_TRANSPORT_VERSION)
+		if (!nt->peer_check ||
+		    ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION) {
+			schedule_delayed_work(&nt->link_work,
+					      msecs_to_jiffies(NTB_LINK_CHECK_MS));
 			return;
+		}
 		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
 		ntb_transport_link_teardown(nt);
 		/*
@@ -1152,6 +1162,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	ntb_peer_spad_write(ndev, PIDX, VERSION, NTB_TRANSPORT_VERSION);
 
+	/*
+	 * The live-link check needs a peer scratchpad read that returns what
+	 * we wrote. Without one, a check would tear down a healthy link.
+	 */
+	nt->peer_check = ndev->ops->peer_spad_read &&
+			 ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+			 NTB_TRANSPORT_VERSION;
+
 	/* Query the remote side for its info */
 	val = ntb_spad_read(ndev, VERSION);
 	dev_dbg(&pdev->dev, "Remote version = %d\n", val);
@@ -1208,6 +1226,8 @@ static void ntb_transport_link_work(struct work_struct *work)
 			ntb_transport_schedule_qp_link(qp, 0);
 	}
 
+	schedule_delayed_work(&nt->link_work,
+			      msecs_to_jiffies(NTB_LINK_CHECK_MS));
 	return;
 
 out1:
-- 
2.34.1

