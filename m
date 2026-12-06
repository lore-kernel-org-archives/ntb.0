Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541059;
	b=GLCwYNTY7h+pdUWylMJTSTkrG5ut5iCH7TuregjbaTh4ym9ohhjBYZnhPHPkFvJB4NQL
	 dM6WOCU4rpDtsf0v4fYzkgBqcyWRjEy78Vivtk4agTUORb/gh5/s7nU+5wjqBN4I58rnc
	 7v9oPX9ccmCiFiJa42czSbbPI9UY/XOPSFra9yOyKZijCjcngWoMB58H/Y06I/FtxSWtU
	 HBoI8FyIulqSb4y7BVw12YflbHdcAovAJtoyFVcfH6ItisrbXP42tJ3Z7F2u4bPK/grGE
	 kmMCbtZQzIXRWxj3GAGsI7uTMlohGXR2FM8fLvSt3hE8Tx53qm86ekL6UQF0E4OImiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
	b=472xvO8N7OfVoS/RfXvhbIkPvFjQ2zftkIE5lPleLUgzFAWcLnvDGl09kM2d+eEA6DI1
	 6Vacnjg0b6LTcLC6GXnxjkxYkx5i23NwPu/QD/VTLzpY2XYJx+SnT/v5LDKbAYAB9MJnN
	 i0r9Tto4Cd8olLyC/c+T0H/9gLtLjsuU5W1OrzSiwThHu5tVBUr2p+A0uvQ9b+27q/PdD
	 rObf/PVtGS1Yc6iC14tAQMzpZxxpQ9JIFX7P6wAKTJ7ZM42WBXFQ5kMyffWizmF8cmzn5
	 +EYHwgKgROn329wnz2U0E2LjI3/9SL3BPXW3dZj5XKQOQTN3ZpVFUc012uO0Ty0lLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2tcNrAu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FD6606A330
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FD6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2tcNrAu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so14758925e9.1
        for <ntb@lists.linux.dev>; Sat, 05 Dec 2026 23:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541057; x=1797145857; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
        b=U2tcNrAuHzyHRz/eGKdCTX7OEp5ET/UyjAg0ETm3OD6qEepApDVPPDwlI10gwpjbsl
         PAz2i4MFgIPgTpdv1kttpsOHuVGmJsSSCCH26i98pez3/bJLZhI/3t5pG/6sSVAceyU+
         RscEUj0w/FIssdXFysPHULNv6Dp8ZnwAfciywWIZWbCh+ykBj/Y6jzlKt1DJKzXwbn/S
         FY/I4WPvWC0iympx7iclWV84wLjae+3BqMuFOE9dPimZ2IV6kHwAp40sIyHtYsvrRCt7
         V50QW/M/NMO2zE4PvIR5k2xUdT0oZ3/lMkEMF+7yuJj8AbGnKZljGPw8jsVSaCfED31z
         KWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541057; x=1797145857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wUgCOtz5qIbVqIjdTeZcyPGKovtlFuaDPG5BiHp9ss=;
        b=VoBjzwG5PiXpILiPDAYgklTb1aWmcJ/wokhZYQKkglaZhjOjvErk5aLYjm4EYuWvV8
         vWaNAGzBbsnlqQ0t7Fciz7QJK28nTtj1tToPRdrAXNEZ/YfNf2cp9e6Xxkfbh0M/tbxS
         VVQimHlJ8xD2n+YqOdAE28CAQQ8G8cHdFu0iNXNuoRiSPuFdLniMEqicqD+YesjYRjoL
         94RBcfKnUrV6bsS6ojkx/zo77Bvbu2HMGBB6JnakOG30LS4mZryw9Rj26TnnUfqKU5tx
         L2kD2d0euU/OfrUdbyTsXMqIoarRzKJpV6C96yQ73HB9hrGmh4fEAA6kIDn8ugF5NAiw
         4qwg==
X-Forwarded-Encrypted: i=1; AL+hErGKeZd8ldXVqpmSpJ4q9sR/dV3WcJ4fkVYvEpvcXXKG2oJtihpc6knd433Gwx/1Cea7B9M=@lists.linux.dev
X-Gm-Message-State: APuU4Z+cefYPjhFHDEwkTDiDUu9qewmys1D/ULJPa+qUDNzrfP9zclxm
	IjpD+gAM6y2EsImdxSvbNsCZArr67IWhExNUOauzCAkZ/+pjbME8p7Wl
X-Gm-Gg: AZFdTZc8Yw2NWuD5X6LJFyKPWCf7ZTfD1N+lIXWDTCU4x3ETVk21Lhzt//PG90ZzoI5
	fB25O9//wvfmX/97Ay0a6NPdE93LUWqQZ9uDSbdlI0Nga89ZArjjMKjG87Z/f+xRIBaQ349If4o
	Ov9aeUpeD8hJlaPSXghY0quk0hEd/cqVx8pbUKhur7GSdLkVsOouYbyDfZYK+BCC7etc+oHkKU0
	RbtJQXT5kdCrsrthh87bEODrfIDzeg8JoOQdzNEdJDvtwi7rVdh9x6uKu1EZmAjgM3IX+k82FQJ
	vXOqpHCmaTQdx5vv+9QAsbvOlZUhDmImwHtEUEon2AkAe3eY4O++ZoaD7TLJvzcW8wKU3YHU8jt
	VyhHLZONAaIp3alzbulGL76CctNkdDpVjCiFNie+71rumErrwKtHsu28WOAag1RXMRsq3nAOstT
	c6Unxx0KX8ttIzO1P8tESWPhXdetMBVMh9+TiWh90NDn2tIMs7kpODUkICFUMUvWzMHRcwFWA62
	N53kxVQaSIsLsg2RyJG8Xnug4hvNh8dZgHtMSm6x0T8KPiVB1g4njAZ7WmCXM3KMKYdh4iGdKZ6
	Fh9aagZsPXEW/P+O063kC0p2QQMh3lspUhQ15FyU0V/Kk50FS+JRVupnQsk5oZ/ulG31Bc0k5m6
	hHzPm1SGaPyRJwRY/CLtGcv++qVXwWRh+88m9V8gBcy3e/dKdmnmN9Pzn93dAnFcJTOYFnOazVX
	aJf/mvJ+yhRwg4
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr137652125e9.5.1796541057290;
        Sat, 05 Dec 2026 23:10:57 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:57 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 1/3] NTB: ntb_transport: Run a pending link cleanup before the next link setup
Date: Sun,  6 Dec 2026 10:09:57 +0300
Message-Id: <20261206070959.8519-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport_event_callback() queues link_cleanup when the link is down
and link_work when it is up. The two are separate work items, so after a
link-down event followed by a link-up event they can run in either
order:

- link_cleanup runs first and finds nt->link_is_up false, so it cancels
  the link_work the link-up event queued. Nothing queues it again.
- link_work runs first and sets the link up, then link_cleanup tears it
  down again.

Either way the transport link stays down until the next link event. It
happens when ntb_transport probes shortly before the peer enables its
link: the event at probe time sees the link down and queues a cleanup,
and the peer's link-up arrives before that cleanup has run.

Set a link_down_pending flag in the event callback before queueing the
cleanup, and have link_work do nothing while it is set. The cleanup
clears the flag under link_event_lock before its teardown, and queues
link_work at the end if the link is up. A cleanup that finds the flag
already clear was queued for an event an earlier cleanup has handled,
and leaves the link alone. link_work also does nothing if the link is
already up, so the requeue cannot set up a live link a second time.
ntb_transport_free() disables both works before it runs the cleanup
itself, so nothing is queued during removal.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb),
with a test-only 200 ms delay of the cleanup work to force the order.
In 100 rounds the cleanup ran after the link-up event in all 100, and
with this patch and the next two the link came up in all of them;
without them it came up in none of the 10 such rounds out of 30.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 39 ++++++++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 3cf2d778b..31c214d14 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,6 +253,8 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* Set on a link-down event, cleared when its cleanup runs */
+	atomic_t link_down_pending;
 	struct delayed_work link_work;
 	struct work_struct link_cleanup;
 
@@ -1016,7 +1018,8 @@ static void ntb_qp_link_down(struct ntb_transport_qp *qp)
 	schedule_work(&qp->link_cleanup);
 }
 
-static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
+static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt,
+				       bool for_event)
 {
 	struct ntb_transport_qp *qp;
 	u64 qp_bitmap_alloc;
@@ -1027,6 +1030,14 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * Clear the flag before the teardown: a link-down event that arrives
+	 * while it runs sets it again and queues another cleanup. If it is
+	 * already clear, an earlier cleanup has handled this event and the
+	 * link may be up again: leave it.
+	 */
+	if (for_event && !atomic_xchg(&nt->link_down_pending, 0))
+		return;
 	atomic_set(&nt->link_is_up, false);
 
 	qp_bitmap_alloc = nt->qp_bitmap & ~nt->qp_bitmap_free;
@@ -1057,17 +1068,27 @@ static void ntb_transport_link_cleanup_work(struct work_struct *work)
 	struct ntb_transport_ctx *nt =
 		container_of(work, struct ntb_transport_ctx, link_cleanup);
 
-	ntb_transport_link_cleanup(nt);
+	ntb_transport_link_cleanup(nt, true);
+
+	/*
+	 * ntb_transport_link_work() does nothing while a cleanup is pending,
+	 * and the cleanup may have cancelled it: set the link up now if the
+	 * link came back.
+	 */
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
+		schedule_delayed_work(&nt->link_work, 0);
 }
 
 static void ntb_transport_event_callback(void *data)
 {
 	struct ntb_transport_ctx *nt = data;
 
-	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1) {
 		schedule_delayed_work(&nt->link_work, 0);
-	else
+	} else {
+		atomic_set(&nt->link_down_pending, 1);
 		schedule_work(&nt->link_cleanup);
+	}
 }
 
 static void ntb_transport_link_work(struct work_struct *work)
@@ -1082,6 +1103,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * The cleanup of an earlier link-down must run first: it frees the MWs
+	 * and clears the scratchpads this would set up. It queues this work
+	 * again when it is done. A link that is already up needs no setup.
+	 */
+	if (atomic_read(&nt->link_down_pending) || atomic_read(&nt->link_is_up))
+		return;
+
 	/* send the local info, in the opposite order of the way we read it */
 
 	if (nt->use_msi) {
@@ -1500,7 +1529,7 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 			ntb_transport_free_queue(qp);
 	}
 
-	ntb_transport_link_cleanup(nt);
+	ntb_transport_link_cleanup(nt, false);
 	ntb_link_disable(ndev);
 	ntb_clear_ctx(ndev);
 
-- 
2.34.1

