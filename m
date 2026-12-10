Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872280;
	b=AF/In0PZAOe40kZQH4K3nVNG0PHAr41km25qICZ84qF/werkQ1AlPKaTmcyH7FcKGriD
	 NEC4NcW/Vz23aZQvS+z5MvPC9yPIz0/w7I0Zv1bJ2XLNLO5xmjkknUeIqkp3C8obioxJC
	 Il6t9T2D9xush/amW7bCXdHjcpbPshGcMKHi8dVt2wx43YwGwlspM6sRKPvkWGLTEbc/+
	 eO4ZakR4CucrBZD+MJ7QERpiQkumYE66NoYf/q0BEg9xFhIm8u3wAzY/p3FBVxqSdHzat
	 Qm7gNI5+uv4ZDB+am/wJ8mNC1T54rLNxqjuWv+2l4FqOv0CZlIUHx/5Fue1c1giLFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
	b=Xd4FWwZvMCgDZ2x8CwxXfY72DShW+43Q9FXS38dnqvFIHGTIWswxrxtIoX7P/yUycm8P
	 Ko/7iMxW0fPH8yN6LOULsECkbvB21Rec0qWjSe3DxsfZ9DzZEZN2Gd5WZumky8KfbCjYN
	 lZvu/2Ftq2fko6+muX5tksfU+lAViwggS+VIDruoEpcAAnHc0yjEDzCFIrkQFdZJk+C6t
	 DwrAx2582Boauz8pjqwDh9djdtjfrL5zbONSwBR8fTHHdwKYYPPEKuwGp4CmtcjavIqpH
	 L27DxXUIw5+/XmTStgv7HvfHTTcBp2bcE7Ys6Z7W+pknGGByfuvidU7yLg6M/B9SFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVE1QNO9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CBF606A68C
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CBF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVE1QNO9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so10916525e9.0
        for <ntb@lists.linux.dev>; Wed, 09 Dec 2026 19:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872278; x=1797477078; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
        b=qVE1QNO9OBRX+YO/QhHCreRV7BdIVdEfjut+Vyi2nGGiDdBdCcrCp8lAn//Sugpsv4
         j5R9ik6XvQ4MBh2+N2X0bzNOUm0M/SgwUyH9lQ/TRVP51OUnxpxH++94SmmILM7SwFiA
         uzPAZHVSjrq6bKEgpePr/v4z0bEPBrDGGEH4gAtplrzVOXPlVLtF2/yBEsZB9p+HM/7p
         ALqmpMbxPVRkaSjifZ77zVsMUAdHAveIq/nhNGowmdJ9urylmDtAuiblJVruJabCuIOF
         vdxbdSwotigf/Ntg6kPCWsYfLva7/xt6Jsk36559dJac2s7K7p4xU8HbFzgJM4+vicM3
         eJZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872278; x=1797477078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/0eBeOim3ERaVdOzBaO0B6gv6Wru7SKL+zNjHNuepY=;
        b=a2BsqPe7nptXCp9lh27BTI14ATtck0zI9U+kdyOKjW3PvCP9sASjUtiZBLkXQRJaGu
         ykeAcAhK6FOQdW6xwR2HKajuTXvraolgo2ngSq/E6guqVCwVz4gkuJW7zo1MRccbNBvA
         nAELt5C0x/uwsEUtm43zybmpbIF24WHrCvCtl9D6B6wEP/JhlRPFH/wL1nYLq3Rm3EQM
         vqwuiFFCKycXvJgkfaphTzLBiOoMCKman42rB6X8zieanrzD9KUG64xNSs9xAnRAtHqD
         85Q7kGH/eiM2P3P5/H5TnTPNVo0fcWLjgNjs5DlLWAixd4yfMgi+SapqeUzsMcXW44y9
         W1+g==
X-Forwarded-Encrypted: i=1; AL+hErH2DpjL83kFE2qob6OoUEDFAcyTWnwu4K0CLKEu1kPXYxVMliJm5ITtlHsC0Z01C7JEMYE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/X+BNPV+a4k120AuUnJI0kd6mjXubiReDhjRrY3npJAD5CwaUK
	6CbAEgb8bhfZuc4xvVm16B30B7G/6v96+3oZwggmLXhklUMhayBebtPt
X-Gm-Gg: AZFdTZd2K2bt4K8J8aq9tWOsEAi/eTtGiiPjbc6X+rTgeSHGZSPLQ+tjsCnDD/Gu7/X
	zx1rvryUQ8LvKxk67+IjcuBgFVL/DRFVN8hcDpkkbwQ3OflwpcqXFX9Uz78ba479IqyZigBUpO4
	79E4gzr26eI8alIvxqwmHW4jA/gX4+2JcBhfa/eRfBaba5G1k2u3QN6lcQfU7KlxfsuDs4Wg6eh
	Kwk9BxQ4Zj98qb9DXtUrwXN08tNO4f+bGV3YhrRXFjGMn/yFkDjE/vKpdxr5Hm/VqWRgrfyZWoM
	37f2f1nD5WNp49yylKN7MuA1LeS9XdMVG4w8udQOfGXePd7OrLgT5Vx7yU2rkZIluLLOdZfGdgJ
	AgrQTXo1F/fX5vJaZbJWqQSLtD5yfXB1TgEBjD/+47SOsotJrN7WE9KaW1Ho5haCxfrnWpmaibC
	4KObs4DuYO81EESsPvXr1QNp6K6b86DIF0y3fUBvChZ3N04Zd8pxxGdM0auwBJNsG1aWHSPxMuY
	99UfN3UPp7SG3L9Dd+nMvdWWJXDc6GVhIfqofpXAcCdsaVJN5RV3IwCeeZVKPdGapG7kVLIehHk
	trRQCHV7fm98ktBaGmc/EWD66bmJgxHjZWgHz890U4glp8jJw8roTKrxHNSxDzVVewR84VKxGmC
	s6XBMoVRTJ5VodDneDFpOM50KhqNOEfigFvGluLu3DJzq4AfAEObwQd1Q+HoB6mqjgKNzhqcseE
	46RFj5+xuXCm2gFkC8oWnhp/mVtRhjExCXrw==
X-Received: by 2002:a05:600c:c16a:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bc13918b06mr42859805e9.20.1796872278043;
        Wed, 09 Dec 2026 19:11:18 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:17 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] NTB: ntb_transport: Do not turn the peer check off on one mismatch
Date: Thu, 10 Dec 2026 06:11:04 +0300
Message-Id: <20261210031104.2544-4-kaynak.oguzhan0@gmail.com>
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

The live-link check is turned on at link setup from one read-back of
the VERSION we have just written to the peer. A mismatch there can also
be the peer clearing its scratchpads for a new handshake, the case the
check is for. The link can then come up without the check, and if the
peer cleared after it had read our info, it waits for a VERSION that
we do not write again.

While the read-back does not match, retry the setup up to
NTB_PEER_CHECK_TRIES times, NTB_LINK_DOWN_TIMEOUT apart, then go on
without the check, as before. The count starts again with each link.
Once a read-back has matched, keep the check on.

Also arm the 1 s timer only when the check is on, and round it with
round_jiffies_relative().

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 41 ++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 8ee52dcc1..3872b671c 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -257,6 +257,7 @@ struct ntb_transport_ctx {
 	unsigned long link_flags;
 	/* Reading back the peer's VERSION works on this device */
 	bool peer_check;
+	unsigned int peer_check_tries;
 	struct delayed_work link_work;
 
 	struct dentry *debugfs_node_dir;
@@ -296,6 +297,8 @@ enum {
 #define NTB_LINK_DOWN_TIMEOUT	10
 /* How often a live link checks that the peer still holds our VERSION */
 #define NTB_LINK_CHECK_MS	1000
+/* Setup retries per link while the VERSION read-back does not match */
+#define NTB_PEER_CHECK_TRIES	3
 
 #define NT_LINK_DOWN		0
 
@@ -1046,6 +1049,7 @@ static void ntb_transport_link_teardown(struct ntb_transport_ctx *nt)
 	lockdep_assert_held(&nt->link_event_lock);
 
 	atomic_set(&nt->link_is_up, false);
+	nt->peer_check_tries = 0;
 
 	qp_bitmap_alloc = nt->qp_bitmap & ~nt->qp_bitmap_free;
 
@@ -1078,6 +1082,13 @@ static void ntb_transport_event_callback(void *data)
 	mod_delayed_work(system_percpu_wq, &nt->link_work, 0);
 }
 
+static void ntb_transport_schedule_link_check(struct ntb_transport_ctx *nt)
+{
+	unsigned long delay = msecs_to_jiffies(NTB_LINK_CHECK_MS);
+
+	schedule_delayed_work(&nt->link_work, round_jiffies_relative(delay));
+}
+
 static void ntb_transport_link_work(struct work_struct *work)
 {
 	struct ntb_transport_ctx *nt =
@@ -1109,11 +1120,11 @@ static void ntb_transport_link_work(struct work_struct *work)
 	 * link alone and check again later.
 	 */
 	if (atomic_read(&nt->link_is_up)) {
-		if (!nt->peer_check ||
-		    ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		if (!nt->peer_check)
+			return;
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
 		    NTB_TRANSPORT_VERSION) {
-			schedule_delayed_work(&nt->link_work,
-					      msecs_to_jiffies(NTB_LINK_CHECK_MS));
+			ntb_transport_schedule_link_check(nt);
 			return;
 		}
 		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
@@ -1164,11 +1175,21 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	/*
 	 * The live-link check needs a peer scratchpad read that returns what
-	 * we wrote. Without one, a check would tear down a healthy link.
+	 * we wrote. Without one, a check would tear down a healthy link. A
+	 * mismatch can also be the peer clearing its scratchpads for a new
+	 * handshake, the case the check is for: try again a few times before
+	 * going on without the check, and once a read has returned what we
+	 * wrote, keep the check on.
 	 */
-	nt->peer_check = ndev->ops->peer_spad_read &&
-			 ntb_peer_spad_read(ndev, PIDX, VERSION) ==
-			 NTB_TRANSPORT_VERSION;
+	if (!nt->peer_check && ndev->ops->peer_spad_read) {
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION)
+			nt->peer_check = true;
+		else if (nt->peer_check_tries < NTB_PEER_CHECK_TRIES) {
+			nt->peer_check_tries++;
+			goto out;
+		}
+	}
 
 	/* Query the remote side for its info */
 	val = ntb_spad_read(ndev, VERSION);
@@ -1226,8 +1247,8 @@ static void ntb_transport_link_work(struct work_struct *work)
 			ntb_transport_schedule_qp_link(qp, 0);
 	}
 
-	schedule_delayed_work(&nt->link_work,
-			      msecs_to_jiffies(NTB_LINK_CHECK_MS));
+	if (nt->peer_check)
+		ntb_transport_schedule_link_check(nt);
 	return;
 
 out1:
-- 
2.34.1

