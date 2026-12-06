Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541066;
	b=aegZR2xk4sXEEDEwRcKq8MG6IXTikkhdVGkBZ0k9xapnRl9NdY/fXjoADjA6i8zXBnbN
	 MW6El98GRpLCjg6pSaWc5SXfZmSgnAWW871m8B3GGX18vEezjIxtL/9jayNvtYMUDIW/y
	 kKRyfRfglCUcU7JfxOdjStgiZxa+ITazjy1ox/YL7n3OY2W7vMB6a/SaUQUDB79J0xLGe
	 kz1cqW2gE4NLAk/IcDIH1rQi0lKIdCrbOWeMoTdhv23SB9XAcv8vWXJ6tE9pt8F5b6Ukm
	 ZguCMTlzBy8kAdgRNx84ctDxwYvmw2WdfDyyHyGK+qz9K43GiIAYbK4STaQYbQa13+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
	b=IeTFZ9HRagHP9u4Qn8xnZA+i0cCT1JlCK/BO7+ig2AdY2hp4ymMRqLQFkliYao/m5qdz
	 Zvw3EJKj9JdDC20xlmCGJ46d4mKJbKhuryhk5dtIago3JesYhbdcflJRpNW/Z4jspftIa
	 vsmU1XBz/qRNweX31XhZ2RgPX80GknPz/UemfHCnY/N/S7osr40s+/GcVdr9VbRUuhDhg
	 mO+zHTX6y5ROiPQPCV1lnL4NJWDnqD7ZyeIrjXXHDEKJ4W6MyTDgARgwF9hSty8PVKYu9
	 xzwsik1wccAE4krm1Tn86GVGbsMIu/TMSm8EY4bXm+Su8Jgt8mlrk6kp8thCWqTMeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojQXAEmL;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9229E606A32F
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9229E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojQXAEmL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so23174945e9.3
        for <ntb@lists.linux.dev>; Sat, 05 Dec 2026 23:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541065; x=1797145865; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
        b=ojQXAEmLgePenFjC9qE4Kk4YUX+JfChV/1MO4R6tLWnMymLBfUpvn8ip1Jc2/dh3P2
         yXEdFMkDj/V0l5ltjwE5Zm3VAd70rBRmqTEyJzon76tPZtA1PL9eXjn/agqodkuUTQT7
         z0+muwfUQ4mWHuBtJCqukFBHnjvy2N4JWXd2rowiJlJLuDqMVq3A+56ISsOQDUDGZtm2
         f4iUXImCB6W55slkAH1aJtbP1fq4lhSp3wXDZ3H/ss+lPX7DlavZr7pe/0RMuR+zAmOU
         bwOmZYKaaQN4O/TPkhvNf4eN17Xk39lO+K8W484gkbjDTAZxdUy+PEThPVz0PioiaSBo
         bL7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541065; x=1797145865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
        b=VjzCbOD/Qfu9jH30S6SE8uwOrrRPe1aNC9nhb3Nbkn7+qzKZFJHrbvn7pccW6HE6JI
         Cfs9CN971fXA5o7I+n23AubB6a75QA+FLCspVvR7hpWKyP5KjrXp3HXkX3+Qy3C5OLXU
         widy+hX0uqXjdj8L+uPMouPnfhCavpQmtzKakZHLErLYpRUxYh84qAQfC9apMsg+ROsb
         4oInEGnxdTXYAr2xIk+bR0n2z+Vipst/96+Uj+16U+oH3RXgwqFD6qcvsBX1FyCabhkJ
         gAvNbqK25f6Msac5InbfGLcY0MGR78Y0pH8DHE6ZOKIT+suSctyhGjw7BlFHsTCKlMTG
         hctA==
X-Forwarded-Encrypted: i=1; AL+hErHpelak+skdu+yzKFUdOmMmtvNJM/UDglx6kGOcB5hfIGMKaxv/UgxzGM+TvGP9xClcetA=@lists.linux.dev
X-Gm-Message-State: APuU4Z8dai5CtDtIU9AmV2ayy6n+EJej4xi/TuH4Oeu95HLgSgsBG1iR
	FMqZ1mz3xi0+1HYeXMzj4UMK/yhfbxV5vL2HmCrpOimAv0+dA23xntm0
X-Gm-Gg: AZFdTZeocaiyw5qIL2O/y/eZ29Unkswbl7iV4V1mlMeuGVINo5lXukz2a6KAj0HrrWo
	YGmUC1186e4cxL018ufTx8icrUxmOpSzKxXGNww4lXAF7JqUBFOF7n9LdWewZpdtZvnXlgUzzd+
	WOnm/RUZ0iFosgYltyeUfCsxfJbTyYHiqusv+xyqBHJdANz4ADv/lH/cWy5JCEFkhBaq36JxmBf
	gqAfInj1JKqYMpX2quWTEKREMMRFBloB+Ozcl6YGvL2OH4t1XWyECicEeSz/MlXjIIk7z/pVD0G
	VSHflLcxSZAGoWPtgwCk1PSDIKic7/HLrISlfjy42S/5aeMV2zP5VedW+huD8na5qnu4jHCm1HE
	wbX/KQDKQfi5TnANK75MDtkHI5lfsekSfWEgV8fGeGiLgSYkhBbPy4GpM1MT546ZlnEJeTSuc/z
	Z3oYXAM+vW0Qlok2BNq2tBWWyu6L7x8qmMKA4dvJvaBGq2H9/YxyoP7f7hIIESC4SHQo+UNsPJa
	gai5EZZEzNYzPtdW+OM3aniezmHEeVvUih1MYSy8MWSC0TEkRlP7KgFApgCHbcweDRnZ3WaDlLt
	ZPXZWR+d+KrH62dbI19dzUjTtDPo7j8Lp3PCBkIgC5bcjvjA/pjcUppFtFfEaqktomsg8zRhEmR
	+Z0ItphEpKKK+uS25bBcK0rTJvLjYF3LY7Kcko3CmcDfpxfQP1ZvLKBFsN09GqPZq0qIRiYWNgf
	x+pPCWec1v315Z
X-Received: by 2002:a05:600c:4703:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bbeb8bf3efmr146338195e9.7.1796541064779;
        Sat, 05 Dec 2026 23:11:04 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:11:04 -0800 (PST)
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
Subject: [RFC PATCH 3/3] NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up
Date: Sun,  6 Dec 2026 10:09:59 +0300
Message-Id: <20261206070959.8519-4-kaynak.oguzhan0@gmail.com>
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

ntb_transport_link_cleanup() clears our scratchpads, which hold what the
peer writes for the link setup. Right after probe, the cleanup for the
link-down seen at probe time can run while the peer is already writing
them for the new link. If it clears them in the middle of the peer's
writes and our link_work then writes ours, the peer reads ours, finishes
its setup and does not write again; our link_work keeps reading an
incomplete set and the link stays down.

In a cleanup work before the transport link has been up for the first
time, keep the scratchpads, except QP_LINKS: a peer that stayed loaded
may have set a bit in it for an earlier link, and it sets the bit again
only after reading the information we write once the cleanup is done.
After the first link-up a cleanup clears everything as before;
ntb_transport_free() always does.

This assumes the scratchpads hold nothing from an earlier link at probe
time. That is normally true after our ntb_transport_free() or a device
reset, but not after a crash or kexec; there the probe-time cleanup used
to clear them.

Seen with a test-only delay of the cleanup work on two KVM guests joined
by an emulated NTB device (qemu-ntb): traces showed the peer finishing
its setup while our MW sizes stayed zero.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 478f2f6a3..5734a7a84 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,6 +253,8 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* The link has been up since probe (under link_event_lock) */
+	bool link_was_up;
 	/* Set on a link-down event, cleared when its cleanup runs */
 	atomic_t link_down_pending;
 	struct delayed_work link_work;
@@ -1056,8 +1058,16 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt,
 
 	/* The scratchpad registers keep the values if the remote side
 	 * goes down, blast them now to give them a sane value the next
-	 * time they are accessed
+	 * time they are accessed. Before the first link-up, keep the link
+	 * information the peer may already be writing for this link, but
+	 * clear QP_LINKS: a peer that stayed loaded may have set a bit in
+	 * it for an earlier link, and it sets it again only after reading
+	 * the information we write once this cleanup is done.
 	 */
+	if (for_event && !nt->link_was_up) {
+		ntb_spad_write(nt->ndev, QP_LINKS, 0);
+		return;
+	}
 	count = ntb_spad_count(nt->ndev);
 	for (i = 0; i < count; i++)
 		ntb_spad_write(nt->ndev, i, 0);
@@ -1193,6 +1203,7 @@ static void ntb_transport_link_work(struct work_struct *work)
 	}
 
 	/* Publish the link only after every QP has been set up. */
+	nt->link_was_up = true;
 	atomic_set_release(&nt->link_is_up, true);
 
 	/*
-- 
2.34.1

