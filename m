Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691158;
	b=voabypLAnKhqKvVK3WmBbD1aGzsVtSkeZv+VGeYAJu0isaz0hMubGhCcaFSAttaCEbGY
	 dPekoHP+JjmDQX4gpMwZCAFxlxd8Kjo9UTzWQj8QxeBG3KYlV1puhwXrSg2HE8Juc4bnb
	 E8o7077dDYskjAz1XqZoVelFyWNQwfh0ZeDwyzjHh/y9r3AT3adOxtR/KxI7thxMazoz0
	 Un/MltgtXUJKXxiowSkYeIjslda88Ljb2ZUXJKfoefSI4eiRn9+0Gip+a9wBXV5EX8WRT
	 d5VDLfDvI4mPw1DUlkpwXCP5CRdWro4C87QuoWC5it4rgoKSINBj1DHW62sUptxsztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VeBJAN/Qg7eA0QFdkp5KWXV5FLgxK8WiecGY9fR5h7w=;
	b=yq1Y6hJDWhiWyuzKoPAWqn2STJCAGmr1OvNKTPxzNOUjMytOSBq9siLo8JAkGlOK1KGv
	 j5IQR1lsGl8zGtHfbxuyjW3oRbvRCOFlAWWVnOZ8iKw0iHQjDZjcJuk/L1mYVQWUIkpF1
	 7v5yCs6qVxBtsPXMDeQN3FOgI7X+9QonaNrmhex78Ro94sDoVtDruma/NwCUSxh3O/Bk+
	 hGnnOTDx8ZQlZksaTh1gTIWoZMNVtYyGpFLy2tlID5jQTddBm3IzZx/exW2MdvrFWLB+P
	 USj7A3xnV+r0Cz3uOqnA9XqQjcl6IQsjEaGncU+QKgeTYH6SfaX6uupaP5XDHN3vV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Glyp+2ZF;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EB6606A32F
	for <ntb@lists.linux.dev>; Tue,  8 Dec 2026 00:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Glyp+2ZF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691157; x=1828227157;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=VeBJAN/Qg7eA0QFdkp5KWXV5FLgxK8WiecGY9fR5h7w=;
  b=Glyp+2ZFlKNqmrE+lDA529dRWIgt4DMFYjhDFsWrswEkhPVqK5sr1LrK
   avg7BKI2OZLr7lFjj6tCzDzC34TwidJywc9oxrHR2nKhRqIQ1rBLCKA1p
   vMM84x6QboE8M4GtT+/vqF0MgbWK2/Sf1+4+arVwuwWHff6LZOlMeD49M
   5ckA29b4EhiR8sGKDVrnOcrqL3QnSzP7vCTTElCbKyowA5IYIMwZplHKf
   FKKs7IfxH6xYxc13PEvEuYXsL5tXS2vqm9roTXM5UhxY2AF4uQ0qvRgPj
   FgTHBsa3TpSQgFtCoV6eu/A6re0BypPtawMFLS0W1q3GE6Blf0Jp9fkHo
   A==;
X-CSE-ConnectionGUID: C3RVA4evSIire/zmH8Njnw==
X-CSE-MsgGUID: fn/aq036SkOC1trPGnnGEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537196"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5537196"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:52:37 -0800
X-CSE-ConnectionGUID: 5PHFp2hwQtut4DvuH14oYw==
X-CSE-MsgGUID: bSGkRP64S+ywduiWqfgRKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15088454"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.159]) ([10.125.108.159])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:52:36 -0800
Message-ID: <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com>
Date: Mon, 7 Dec 2026 17:52:34 -0700
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late
 link cleanup
To: Koichiro Den <den@valinux.co.jp>,
 Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Jon Mason <jdmason@kudzu.us>, Allen Hubbe <allenbh@gmail.com>,
 Logan Gunthorpe <logang@deltatee.com>, Frank Li <Frank.Li@kernel.org>,
 ntb@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
 <axa_BkalxhmrR1nb@z790sl>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <axa_BkalxhmrR1nb@z790sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 7:25 AM, Koichiro Den wrote:
> On Sun, Dec 06, 2026 at 10:09:56AM +0300, Oguzhan KAYNAK wrote:
>> ntb_transport can stay link-down after both sides have loaded it. The
>> event at probe time sees the link down and queues link_cleanup; the
>> peer's link-up queues link_work; if the cleanup runs after that, it
>> either cancels link_work, or tears the new link down, or clears the
>> scratchpads while the peer writes them. In each case nothing sets the
>> link up again until the next link event.
>>
>> 1/3 orders the two works: link_work does nothing while a link-down's
>> cleanup is pending, and the cleanup queues link_work when it is done.
>> 2/3 retries link setup on a zero peer MW size instead of giving up.
>> 3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
>> first link-up, so it does not clear what the peer is already writing
>> for this link.
>>
>> What this does not cover, and why it is an RFC: after the link has been
>> up, a cleanup still clears all scratchpads and can do so while the peer
>> rewrites them on a real bounce. The peer keeps retrying until it reads
>> ours, so with 1/3 and 2/3 it normally writes them again, but a clear
>> between its last write and its read would leave us with an incomplete
>> set; and a clear between the high and low halves of an MW size gives a
>> wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
>> catch. I did not see either in testing. Also, 3/3 assumes the
>> scratchpads hold nothing from an earlier link at probe time, normally
>> true after our ntb_transport_free() or a device reset but not after a
>> crash or kexec. A clear at probe while the link is still down would
>> cover that, unless the peer can write them then. Closing all of this
>> seems to need a change to the handshake (a generation number, or
>> clearing on the link-down event itself); I would like to hear which
>> direction you prefer.
> 
> FWIW, ideally I'd go with the generation number approach, but I suspect that
> would take a fair bit of rework around ntb_transport_link_work(). I wonder
> how much of v1 would carry over in that case.
> Anyhow I'd be interested to hear from Jon, Dave or Allen on this too.

Thanks Oguzhan for digging into this, and for qemu-ntb. It made it
easy to try a few alternatives.

I think the root issue is that link-down and link-up go to two separate
work items that can run in either order. Rather than ordering them with
a flag, how about one link work that handles both?

The event callback records a link-down and always queues link_work.
link_work tears down first if a down was seen, then sets up if the
hardware link is up. The event path no longer cancels link_work.

For the scratchpads, maybe clear them in the event callback on the
link-down itself instead of in the work. That shrinks the window where
the clear wipes what the peer wrote for the next link-up. The read-back
check below catches the rest.

ntb_spad_write() is a plain MMIO or memory store on all the drivers that
have scratchpads, so it should be ok in that context. I also took your
v2 idea of clearing them in probe before ntb_set_ctx().

With that I don't think 2/3 is needed. As sashiko pointed out, it can
also retry forever once the peer has read our VERSION.

One thing to watch out for. The old link_work re-ran the whole setup on
every link-up event. That is what recovered a side that missed a
link-down the peer saw. The link_is_up check in 1/3 drops that.

I tried it on qemu-ntb with one end's link-down events dropped. Oguzhan's
t4-churn test, where both ends load and reload ntb_transport under
traffic, gets stuck in the first round with that check.

I kept the recovery by reading back the VERSION we wrote into the peer's
scratchpad. The peer clears it when its link goes down or it reloads.
If it's gone, we tear down and set up again.

On the handshake question, I'd rather not bump NTB_TRANSPORT_VERSION.
The two ends can run different kernels. The POC does the same VERSION
read-back once a second while the link is up. That gives us an ack of
sorts without changing the wire format.

The periodic check catches a peer that clears its scratchpads after it
has already read ours. Koichiro, I think that covers most of what the
generation number was for. Thoughts?

I hacked up some code using LLM to see if it's something we can agree on.

The POC is on top of Koichiro's v4 series:
https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/log/?h=ntb-linkup-poc
The last patch is test only. It adds the same test_cleanup_delay_ms knob
as the qemu-ntb test diff, so both can run the same link-up race test.

The tests are the ones in Oguzhan's qemu-ntb doc:
https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md

In t5-linkup-race, one end loads ntb_transport up to 30ms after the
other, and the link has to come up within 10s.

With the 200ms forced delay, v4 alone brought the link up in 39 of 50 rounds. With qntb's 100
ms link dwell set to 0 it was 29 of 50. Your RFC and the POC came up in
all 50 both ways.

With one end's link-down events dropped, t4-churn passed 20/20 with v4
and the POC. Your RFC got stuck in round 1. The POC also passed stock
t4-churn 50/50, t3-unbind-under-load 30/30 with and without DMA, and
t5-linkup-race with four CPU hogs on one end 200/200.

I also tried a 300ms skew between the two ends' view of the link. Every
variant fails there eventually, v4 included, mostly at the QP level. I
wouldn't read much into it since PCIe hardware doesn't behave that way.

I added a few qntb properties for this (link-dwell-ms, event-lag-ms,
state-lag-ms, drop-link-down) and per-end device options, in case you
want them in qemu-ntb:
https://github.com/davejiang/qemu-ntb/tree/dj-link-timing

The live check depends on ntb_peer_spad_read() returning the remote's
value. There's a readback self-check that turns it off if not. Can
someone please try this on their hardware?

Feel free to add additional comments Jon.

DJ


> 
> Best regards,
> Koichiro Den
> 
>>
>> This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
>> ntb_transport: Miscellaneous fixes" [1], which reworks the same
>> functions; the race is older than that series. Not for stable as is.
>>
>> Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
>> [2]), not on NTB hardware: guest A loads ntb_transport, guest B 0-30
>> ms later; the link must come up within 10 s. A test-only change [3]
>> delays the cleanup work by 200 ms to force the order; kprobe traces
>> (ktrace=1 in [3]) tell the rounds in which the cleanup ran after the
>> link-up event on A:
>>
>>                      rounds   cleanup after   link came up in
>>                               link-up         those rounds
>>   v4 series              30   10              0
>>   + this series         100   100             100
>>
>> With the v4 series the 10 window rounds were the only failures; with
>> this series all 100 rounds came up. Without the delay, with four
>> busy-loop processes on A while it loads, the link did not come up in 4
>> of 560 rounds with the v4 series and in 3 of 115 rounds without it
>> (short runs: without the v4 series the guests stop at the removal-time
>> bugs it fixes). With this series 200 such rounds all came up; such runs
>> hit the window only once or twice in 200 rounds, so the forced runs are
>> the real test. With this series the unbind-under-load test (use_dma=1)
>> and the load/unload test (use_dma=1 and 0) in [3] pass, 100 rounds
>> each.
>>
>> AI (Claude) was used to write and run the tests and to write the
>> reports; I ran the tests and confirmed the results.
>>
>> [1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
>> [2] https://github.com/oguzhankynk/qemu-ntb
>> [3] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
>>
>> Oguzhan KAYNAK (3):
>>   NTB: ntb_transport: Run a pending link cleanup before the next link
>>     setup
>>   NTB: ntb_transport: Retry link setup on a zero peer MW size
>>   NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up
>>
>>  drivers/ntb/ntb_transport.c | 60 +++++++++++++++++++++++++++++++++----
>>  1 file changed, 54 insertions(+), 6 deletions(-)
>>
>>
>> base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
>> prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
>> prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
>> prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
>> prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
>> prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
>> prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
>> prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
>> prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
>> prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
>> prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
>> prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
>> prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
>> prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
>> prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
>> prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
>> -- 
>> 2.34.1
>>

