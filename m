Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872277;
	b=hjH24M+YLFwK+lAhP4ZOgbTLbdsaJOJa+yWWK4pQOPudriObKV29SnOLQL6EgsIOKY/5
	 iF/sk2GaEe2ieI2rfFcFHrz5XxAlg4j2bqD+QkktzxJdXlfpEfbD80VYQ1WIDW9zMd9Sk
	 i0xGUDH+yKEAJARzflKhkw8u/OcfiIlp/eIGUEEIvV1rpL8PWPBJTkKifN+BZEkPtobwI
	 JhWRGBw8jTdgQRLwdgG/zqYWvKIFEs8aKBrrIKq2DgUHv/AmvteSsrc8X10CBEAzd8CIv
	 sOfUiQbq03flLx+d8wQbSXlfPx6I0Y0YDDNliMzBh0po+8ozsogQHz+x89fViJyLsuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
	b=eBtuy9hJx+2P4rnTFGuH5iPG2mJkpSyWREwgAwhpRXTjA0/YqKMoMT7xDGeIWFDij+x8
	 MwWnC8VQPOdiWFPgA/NKjvcBniO2LK7E+rRlOAi8IrPwdQB96KumCOC7udrQMaUYE6KIi
	 +k5Iu9TJDvYnchi0hpJxCsGBDObJmfMC7Bln817jyTymZcqguek0Ux5FHetD0lH8WEUIR
	 Xy1PwJ24p41t1KQ3iPqbgAInkrOsLrLKff4jX4Vo2zSjaPOTZ6GCalADdJ+A54l2QuWNh
	 7CsYlGfSW+I2gKi7HHQGOxfvv7KqNHZ8FNZMJ7TYBPEDhHTnrzSq52svDRPdKdKK9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I07Cqvl/";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A9D606A31D
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I07Cqvl/
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so13342015e9.0
        for <ntb@lists.linux.dev>; Wed, 09 Dec 2026 19:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872275; x=1797477075; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
        b=I07Cqvl/YPLctADabZM2p5HSyAt7TyzA87J9XcesPrpRrWUc88LN3UH2fPD9C/TEZr
         hiAP5K3PKO9yAYxCBx9NtaOxUq9FRMFFHRqWwzWt+8Dwq3u85q4t0E62DCcE7sAiFOwb
         x0J21xHxbqrXNXIDvhvC+x8LtHz9/ndcRqMDfCT9CGgD1mJtFNDKsu0jF00+PZtcKMJy
         mLQjSvJmTNpMtvR/eP/IiUaDLrehkzdar+4NvD7avjZZl2VyDEs3qy4ZWsmN/w0UfrZK
         O+D2D9XEcZX1nqceAottdtw3b+xaMdKWVNR1hYb9EnRCWSPElyqAZnJDMOPFutVckvqh
         EUuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872275; x=1797477075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQPigDiIRBFAwYl7ddlEBdosoGDj5acivuuvUALMp1o=;
        b=0vN/UEep/tHQzqkxwa7tvmXLaRVMEl6ZdqOxg+0px5smLWMQH7HQ19jHQD0RXh8yU6
         jGZrac5LRUmMpUmpSgy4MT5ZT1qZbBgxavvJhYssTKZ4nZA/zePGH7OUZHjZpCYSR9kM
         z0PgkgeJTfbY+Q+bzGgqe0SCYxV9bd2qN2wO++A2etB9rwx3Qdxg6K98Hi+dYIJETuPX
         6Wi4BwUB/D+W0RFyqcxBptN7ee3nRevrcwQnaCsOIA8tCDp0PlFJFVlqv8EJSalk9Nqj
         qHUrLvm2m29ss2u5LammaDcMPVRIiz0L/5lwZBo3usSenE4LqLzKIZx4y7Wm2KV44zGT
         PL+w==
X-Forwarded-Encrypted: i=1; AL+hErEtxXh2h2mBDsCLTfPAI2eHRaYe0AbM/zcxPQlt5KjTI3DIfkETehUG1Ph2Wh1UnI/5AyU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+tUyZJ/eMcvth2M9Tu7vlBW5AvzDE2rhJ4qEwI0tmsq2fUtnck
	DtGNjEdDxB3F9/cCX6s+YRblJdIi3NCEuIkB6FvlPy0rkw01YxeOoLcdxDtS0UDYF48=
X-Gm-Gg: AZFdTZc5AlNjOQKJLdOjb1lESR74cER+UBQVLIfFHTFIRV/zRCFqr3fkeHkSCQby7EE
	cX+m+WV0kWu0dFnv6OqtHgPGnt9Ry5Ceg0jHfabNha+D73d3czLAOJQFmsx0U+c1+58Kh6fZVrR
	/6Xqhuwt0rvBHZWF9ryTBGdPb03G4ULQDlFaTEgPfYyrO44A7XbzEIUZWVMWSRHdgPwkRqKPcFa
	PGF3kaQJHjWViZHsMO7KezUPWmjn6sKvSOTMjureBYk3QnLqxo/6O8dbHlT7vWx8SiKDuvnk4Ms
	1C1Ccp0/SGxwjXvV+MjwdpUTx6/W1aDdkEmIT06PyCR4tYShGs4vrpzJMb9jR5ulz7V5gvw6YTN
	a6frQW+SsgkLsvxLaQhNyATS2trYpZiubs4w/rWfypt98IlU0trH15J/GoLsEQozA5k4ae8Zzbm
	etlszQZbWfvjpt2ixdfPHDS7CZef+lktKP00QSyoiMoc+czAKy4ToTgUOUshAH8gTfLH6KaVCgc
	GcDkcoHVCJ7pWQRY5YbeBeaumB6uVvE2QiKw4vcN8BRlugFGuyOC3txHDKyCRpnami9ypzPx6AN
	928Wzk+2mYz9nu+RCk8EZU2+RuL0uZWLQHCkvlaUe81MnDCkMTPY/2Fx2cVg25jA5N807fucW38
	zgMqnji1yuUObCirV3/7WUkPSPJX7eJn+B0ZSIhuk/9rYgUJ8igCDIWnKxgHJN37bNXjCm+6rIN
	lqZqi32lZutYLu
X-Received: by 2002:a05:600c:6385:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bc0ece5bcbmr74002765e9.3.1796872274611;
        Wed, 09 Dec 2026 19:11:14 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:14 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Thu, 10 Dec 2026 06:11:01 +0300
Message-Id: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport can stay link-down after both sides have loaded it. A
link-down's cleanup that runs after the next link-up's setup cancels or
tears down the new link, or clears the scratchpads the peer has just
written [1]. And the scratchpad handshake has no ack: if the peer
clears its scratchpads after it has read ours, for example on a
link-down it sees later than we do, it waits for our info and we never
write it again.

This series follows Dave Jiang's approach from the RFC thread [2].
Patches 1 and 2 are the first two patches of his ntb-linkup-poc branch
[3], unchanged and with him as author, as he offered:

1/3 handles link-up and link-down in one work item, so a teardown
always runs before the next setup, and clears the scratchpads on the
link-down event itself and at probe. On a link event while the link is
up, it reads back the VERSION we wrote into the peer's scratchpad and
sets the link up again if the peer has cleared it.

2/3 repeats that check once a second while the link is up, so a peer
that started a new handshake is noticed without a link event.

Koichiro Den had also thought about a single link worker [4].

3/3 is mine, on top of 2/3. 2/3 turns the check on or off at setup
from one read-back of VERSION, but a mismatch there can also be the
peer clearing its scratchpads at that moment. 3/3 retries the setup a
few times for each link before it goes on without the check, and keeps
the check on once a read-back has matched. It also arms the 1 s timer
only when the check is on and rounds it, as 2/3 suggests.

I left out the third patch of the branch, which stops link_work on the
probe error path after ntb_bus_init(). ntb_bus_init() always returns 0
today, so that path is not taken; the patch would matter if it could
fail.

Limits: the check needs a peer scratchpad read that returns what we
wrote. The in-tree drivers with scratchpads (amd, epf, intel, switchtec,
pci-epf-vntb) all implement peer_spad_read. Where the read-back does
not match, the link comes up without the check, and a side that missed
a link-down stays down until it sees a link-down event or ntb_transport
is reloaded. The check costs one peer scratchpad read per second while
the link is up.

Changes since the RFC [1]:
- The RFC's approach (ordering the cleanup and link works, keeping the
  scratchpads in a cleanup before the first link-up) is replaced by
  Dave's single link work and VERSION check, as discussed in [2].
- The RFC's retry on a zero peer MW size is dropped.

This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
ntb_transport: Miscellaneous fixes" [5].

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
[6]) with KASAN, lockdep and DEBUG_ATOMIC_SLEEP, not on NTB hardware.
The forced-order runs add the test-only test_cleanup_delay_ms patch
from Dave's branch, which delays the link-down teardown by 200 ms; it
is not part of this series. The link must come up within 10 s after
the second side loads:

                                       v4 series     + this series
  teardown delayed 200 ms              90 of 100     100 of 100
  same, device link dwell off          41 of 50       50 of 50

With one end's link-down events dropped by the device, that end has to
notice the peer's new handshake by the check:
- load/unload churn: 30 of 30 rounds;
- peer VM stopped under load and continued, no reload: the link was
  back in 10 of 10 rounds, within 100 ms of the peer going on.
That end logged "peer reset the link" once per round. The v4 series
passes these as well, by running the setup again on every link-up
event.

Also passed with this series:
- 4 busy CPUs while loading (100 rounds), device link dwell off (50);
- an old link info set in both ends' scratchpads before the peer's
  driver loads (10);
- a peer running the v4 series without this one (20);
- 5 minutes idle: the check ran once a second on each end and reset
  nothing.
And with a remote_rx_info fix that I am posting separately applied as
well: link state delayed 50 and 300 ms on one end, link events delayed
50 ms, use_dma=1, use_msi=1, ntb_perf run before each load, unbind and
peer VM stops under load, and the v4 series on the peer both ways.
With the check forced off, the forced-order runs still passed, and a
dropped link-down left that end down, as described above.

Tests of the read-back on NTB hardware would help a lot.

AI (Claude) was used to write 3/3, and to write and run the tests; I
reviewed the code and checked the results.

[1] https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/r/568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/log/?h=ntb-linkup-poc
[4] https://lore.kernel.org/r/i3b4kyeuwyjssav2kne5uhxmltwl2bmug2weyfaujxtrwlkuox@ms6ozb55tmz5/
[5] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
[6] https://github.com/oguzhankynk/qemu-ntb

Dave Jiang (2):
  NTB: ntb_transport: Handle link events in one work item
  NTB: ntb_transport: Check that the peer still holds our link info

Oguzhan KAYNAK (1):
  NTB: ntb_transport: Do not turn the peer check off on one mismatch

 drivers/ntb/ntb_transport.c | 141 +++++++++++++++++++++++++++++-------
 1 file changed, 113 insertions(+), 28 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
-- 
2.34.1

